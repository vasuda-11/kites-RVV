#include "registermodel.h"
#include "common/register_names.h"
#include <QApplication>
#include <QBrush>
#include <QDebug>
#include <QPalette>
#include <QByteArray>
#include <QStringList>
#include <cstring>

namespace Kites
{

namespace
{
/**
 * Decimal view of a 128-bit vector register: only the active elements, i.e. the first `vl`
 * elements at the current SEW (both set by vsetvli), lowest element first,
 * e.g. "[3,12,0,84]" for e8 with vl = 4 / "[5,-3,100,7]" for e32 with vl = 4.
 * Elements are unsigned by default (pixels, counts); `showSigned` reinterprets each element as a
 * two's-complement number (255 at e8 becomes -1).
 */
QString vectorDecimalString(const std::array<uint8_t, 16> &value, uint64_t vtype, uint64_t vl,
                            bool showSigned)
{
    unsigned sew_bytes = 1u << ((vtype >> 3) & 0b111); // vsew: 0 -> e8, 1 -> e16, 2 -> e32, 3 -> e64
    if (sew_bytes > 8)
        sew_bytes = 1;
    const uint64_t maxElements = 16 / sew_bytes; // VLEN / SEW
    const uint64_t count = (vl < maxElements) ? vl : maxElements;
    QStringList elements;
    for (unsigned i = 0; i < count * sew_bytes; i += sew_bytes)
    {
        uint64_t raw = 0;
        for (unsigned k = 0; k < sew_bytes; ++k)
            raw |= static_cast<uint64_t>(value[i + k]) << (8 * k);
        if (!showSigned)
        {
            elements << QString::number(static_cast<qulonglong>(raw));
            continue;
        }
        qint64 signedValue = 0;
        switch (sew_bytes)
        {
        case 1:
            signedValue = static_cast<int8_t>(raw);
            break;
        case 2:
            signedValue = static_cast<int16_t>(raw);
            break;
        case 4:
            signedValue = static_cast<int32_t>(raw);
            break;
        default:
            signedValue = static_cast<qint64>(raw);
            break;
        }
        elements << QString::number(signedValue);
    }
    return QString("[") + elements.join(QString(",")) + QString("]");
}
} // namespace

RegisterModel::RegisterModel(QObject *parent, RegisterFile *regfile) : QAbstractTableModel(parent)
{
    m_currentRegisterFile = regfile;
    connect(m_currentRegisterFile, &RegisterFile::updateRegister, this,
            &RegisterModel::updateRegisterValue);
    connect(m_currentRegisterFile, &RegisterFile::updateFRegister, this,
            &RegisterModel::updateFRegisterValue);
    connect(m_currentRegisterFile, &RegisterFile::updateVRegister, this,
        &RegisterModel::updateVRegisterValue); 
    connect(m_currentRegisterFile, &RegisterFile::updateCsr, this,
        &RegisterModel::updateCsrValue);          
    connect(m_currentRegisterFile, &RegisterFile::registerResetSignal, this,
            &RegisterModel::registerResetSlot);

            
}

int RegisterModel::rowCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent);
    return 99;
}

int RegisterModel::columnCount(const QModelIndex &parent) const
{
    Q_UNUSED(parent);
    return 3;
} // Register name, alias, value

void RegisterModel::setDisplayBase(Base base)
{
    beginResetModel();
    m_displayBase = base;
    endResetModel();
}

void RegisterModel::setVectorSigned(bool showSigned)
{
    beginResetModel();
    m_vectorSigned = showSigned;
    endResetModel();
}

QVariant RegisterModel::headerData(int section, Qt::Orientation orientation, int role) const
{
    if (role != Qt::DisplayRole)
        return QVariant{};

    if (orientation == Qt::Horizontal)
    {
        switch (section)
        {
        case 0:
            return QString("Register");
        case 1:
            return QString("Alias");
        case 2:
            return QString("Value");
        }
    }

    return QVariant{};
}

QVariant RegisterModel::data(const QModelIndex &index, int role) const
{
    if (!m_currentRegisterFile)
        return QVariant{};

    if (role == Qt::TextAlignmentRole)
    {
        return Qt::AlignCenter;
    }
    if (role == Qt::BackgroundRole)
    {
        if (static_cast<size_t>(index.row()) == m_highlightedRegisterIndex)
        {
            return QBrush(QColor("#b13232fd")); // Highlight color for the updated register
        }
    }
    if (role == Qt::DisplayRole || role == Qt::ToolTipRole)
    {
        size_t row = static_cast<size_t>(index.row());
        switch (index.column())
        {
        case 0: // Register Name
    if (row < 32)
    {
        return QString("x%1").arg(row);
    }
    else if (row < 64)
    {
        return QString("f%1").arg(row - 32);
    }
    else if (row < 96)
    {
        return QString("v%1").arg(row - 64);
    }
    else if (row == 96)
    {
        return QString("vl");
    }
    else if (row == 97)
    {
        return QString("vtype");
    }
    else
    {
        return QString("vlenb");
    }
        case 1: // Register Alias
{
    if (row < 32)
        return QString(register_names::kGprAliases[row]);
    else if (row < 64)
        return QString(register_names::kFprAliases[row - 32]);
    else
        return QString("");
}
        case 2: // Register Value
        {
            if (row < 32)
            {
                uint64_t value = m_currentRegisterFile->ReadGpr(row);
                switch (m_displayBase)
                {
                case Base::Binary:
                    return QString("0b%1").arg(QString::number(value, 2));
                case Base::Decimal:
                    return QString::number(static_cast<int64_t>(value));
                case Base::Hexadecimal:
                    return QString("0x%1").arg(QString::number(value, 16).toUpper());
                }
            }
            else if (row < 64)
            {
                int fIndex = row - 32;

                // read raw bits of FP register (you must have this function)
                uint64_t raw = m_currentRegisterFile->ReadFpr(fIndex);

                switch (m_displayBase)
                {
                case Base::Binary:
                {
                    return QString("0b%1").arg(QString::number(raw, 2));
                }

                case Base::Decimal:
                {
                    uint32_t upper32 = static_cast<uint32_t>(raw >> 32);
                    if (upper32 == 0)
                    {
                        // Single-precision float (F-extension): value in lower 32 bits
                        uint32_t lower32 = static_cast<uint32_t>(raw & 0xFFFFFFFF);
                        float fval;
                        memcpy(&fval, &lower32, sizeof(float));
                        return QString::number(static_cast<double>(fval), 'g', 8);
                    }
                    else
                    {
                        // Double-precision (D-extension): full 64 bits
                        double dval;
                        memcpy(&dval, &raw, sizeof(double));
                        return QString::number(dval, 'g', 16);
                    }
                }

                case Base::Hexadecimal:
                {
                    return QString("0x%1").arg(QString::number(raw, 16).toUpper());
                }
                }
            }
            else if(row<96)
            {
                int vIndex = static_cast<int>(row - 64);

    auto value = m_currentRegisterFile->ReadVpr(vIndex);

    QString hexValue;

    for (int i = 0; i < 16; i++)
    {
        hexValue += QString("%1")
                        .arg(value[i], 2, 16, QChar('0'))
                        .toUpper();
    }

    switch (m_displayBase)
    {
        case Base::Hexadecimal:
            return QString("0x") + hexValue;

        case Base::Binary:
        {
            QString binaryValue;

            for (int i = 0; i < 16; i++)
            {
                binaryValue += QString("%1")
                                   .arg(value[i], 8, 2, QChar('0'));
            }

            return QString("0b") + binaryValue;
        }

        case Base::Decimal:
            return vectorDecimalString(value, m_currentRegisterFile->ReadCsr(0xC21),
                                       m_currentRegisterFile->ReadCsr(0xC20), m_vectorSigned);
    }
            } // TODO : add floating point register support

            else
{
    size_t csrAddress;

    if (row == 96)
        csrAddress = 0xC20; // vl
    else if (row == 97)
        csrAddress = 0xC21; // vtype
    else
        csrAddress = 0xC22; // vlenb

    uint64_t value = m_currentRegisterFile->ReadCsr(csrAddress);

    switch (m_displayBase)
    {
    case Base::Hexadecimal:
        return QString("0x%1").arg(QString::number(value, 16).toUpper());

    case Base::Binary:
        return QString("0b%1").arg(QString::number(value, 2));

    case Base::Decimal:
        return QString::number(value);
    }
}
        }
        default:
            return QVariant{};
        }
    }
    return QVariant{};
}

void RegisterModel::changeRegisterFile(RegisterFile *regfile)
{
    beginResetModel();
    m_currentRegisterFile = regfile;
    connect(m_currentRegisterFile, &RegisterFile::updateRegister, this,
            &RegisterModel::updateRegisterValue);
    connect(m_currentRegisterFile, &RegisterFile::updateFRegister, this,
            &RegisterModel::updateFRegisterValue);
    // maybe we can directly connect it to
    connect(m_currentRegisterFile, &RegisterFile::updateVRegister, this,
        &RegisterModel::updateVRegisterValue);
    connect(m_currentRegisterFile, &RegisterFile::updateCsr, this,
        &RegisterModel::updateCsrValue);    
    connect(m_currentRegisterFile, &RegisterFile::registerResetSignal, this,
            &RegisterModel::registerResetSlot);
    endResetModel();
}

void RegisterModel::registerResetSlot()
{
    beginResetModel();
    endResetModel();
}

void RegisterModel::updateRegisterValue(size_t regIndex, uint64_t value)
{
    //QModelIndex index = this->index(static_cast<int>(regIndex), 2);
    m_highlightedRegisterIndex = regIndex; // Update highlighted register index
    // emit dataChanged(index,index);
    beginResetModel();
    endResetModel();
}

void RegisterModel::updateFRegisterValue(size_t regIndex, uint64_t value)
{
    //QModelIndex index = this->index(static_cast<int>(regIndex + 32), 2);
    m_highlightedRegisterIndex = regIndex + 32; // Update highlighted register index
    // emit dataChanged(index,index);
    beginResetModel();
    endResetModel();
}

void RegisterModel::updateVRegisterValue(
    size_t regIndex,
    std::array<uint8_t, 16> value)
{
    Q_UNUSED(value);

    m_highlightedRegisterIndex = regIndex + 64;

    beginResetModel();
    endResetModel();
}

void RegisterModel::updateCsrValue(size_t csrAddress, uint64_t value)
{
    Q_UNUSED(csrAddress);
    Q_UNUSED(value);

    // Refresh the model so displayed CSR values are read again.
    beginResetModel();
    endResetModel();
}
} // namespace Kites
