.text

# ------------------------------------------------
# 1. Scalar setup and arithmetic
# ------------------------------------------------

li x6, 0x1000
li x7, 0x1100
li x8, 0x1200

li x21, 10
li x22, 20

add x23, x21, x22       # x23 = 30
sub x24, x22, x21       # x24 = 10
mul x25, x21, x22       # x25 = 200

# ------------------------------------------------
# 2. Prepare vector input A = {4, 8, 12, 16}
# ------------------------------------------------

li x20, 4
sb x20, 0(x6)
li x20, 8
sb x20, 1(x6)
li x20, 12
sb x20, 2(x6)
li x20, 16
sb x20, 3(x6)

# Input B = {1, 20, 12, 100}

li x20, 1
sb x20, 0(x7)
li x20, 20
sb x20, 1(x7)
li x20, 12
sb x20, 2(x7)
li x20, 100
sb x20, 3(x7)

# ------------------------------------------------
# 3. Configure and load vectors
# ------------------------------------------------

li x5, 4
vsetvli x11, x5, e8, m1

vle8.v v1, (x6)
vle8.v v2, (x7)

# Scalar instructions between vector operations

add x26, x23, x24       # x26 = 40

# ------------------------------------------------
# 4. Standard vector arithmetic
# ------------------------------------------------

vadd.vv v3, v1, v2      # {5, 28, 24, 116}

# More scalar arithmetic

mul x27, x26, x21       # x27 = 400

# ------------------------------------------------
# 5. Custom vector instruction
# ------------------------------------------------

vabd v4, v1, v2         # {3, 12, 0, 84}

# Scalar reduction of absolute differences

vsad x28, v1, v2        # x28 = 99

# ------------------------------------------------
# 6. Store vector results
# ------------------------------------------------

vse8.v v3, (x8)

li x9, 0x1300
vse8.v v4, (x9)
