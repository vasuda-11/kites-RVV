#pragma once
#include "ui/common/display_base_types.h"
#include "processor/registers.h"
#include <QAbstractTableModel>
#include <memory>
#include <array>
namespace Kites
{

/**
 * @brief This class represents a model for displayin and
 * managing the register file in a tabular format.
 *
 */
class RegisterModel : public QAbstractTableModel
{
    Q_OBJECT
  public:
    explicit RegisterModel(QObject *parent = nullptr, RegisterFile *regfile = nullptr);
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    int columnCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant headerData(int section, Qt::Orientation orientation,
                        int role = Qt::DisplayRole) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;

    void setDisplayBase(Base base);
    /// Decimal view of vector registers: false = unsigned elements (default), true = signed.
    void setVectorSigned(bool showSigned);
    void changeRegisterFile(RegisterFile *regfile);

  private:
    RegisterFile *m_currentRegisterFile;
    Base m_displayBase = Base::Hexadecimal;
    bool m_vectorSigned = false;
    size_t m_highlightedRegisterIndex = -1; // No register highlighted by default
  public slots:
    void updateRegisterValue(size_t regIndex, uint64_t value);
    void registerResetSlot();
    void updateFRegisterValue(size_t regIndex, uint64_t value);
    void updateVRegisterValue(
        size_t regIndex,
        std::array<uint8_t, 16> value);
    void updateCsrValue(size_t csrAddress, uint64_t value);    
};

} // namespace Kites
