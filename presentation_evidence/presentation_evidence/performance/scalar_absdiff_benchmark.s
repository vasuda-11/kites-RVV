
.text

# Input arrays
li x9, 0x1000
li x10, 0x1100

# A = {10, 20, 30, 40}
li t0, 10
sb t0, 0(x9)
li t0, 20
sb t0, 1(x9)
li t0, 30
sb t0, 2(x9)
li t0, 40
sb t0, 3(x9)

# B = {3, 5, 7, 9}
li t0, 3
sb t0, 0(x10)
li t0, 5
sb t0, 1(x10)
li t0, 7
sb t0, 2(x10)
li t0, 9
sb t0, 3(x10)

# Output array
li x8, 0x1200

# Element 0
lbu t0, 0(x9)
lbu t1, 0(x10)
bltu t0, t1, scalar0_b_greater
sub t2, t0, t1
j scalar0_store
scalar0_b_greater:
sub t2, t1, t0
scalar0_store:
sb t2, 0(x8)

# Element 1
lbu t0, 1(x9)
lbu t1, 1(x10)
bltu t0, t1, scalar1_b_greater
sub t2, t0, t1
j scalar1_store
scalar1_b_greater:
sub t2, t1, t0
scalar1_store:
sb t2, 1(x8)

# Element 2
lbu t0, 2(x9)
lbu t1, 2(x10)
bltu t0, t1, scalar2_b_greater
sub t2, t0, t1
j scalar2_store
scalar2_b_greater:
sub t2, t1, t0
scalar2_store:
sb t2, 2(x8)

# Element 3
lbu t0, 3(x9)
lbu t1, 3(x10)
bltu t0, t1, scalar3_b_greater
sub t2, t0, t1
j scalar3_store
scalar3_b_greater:
sub t2, t1, t0
scalar3_store:
sb t2, 3(x8)
