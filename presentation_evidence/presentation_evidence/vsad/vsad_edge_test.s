
.text

# Set AVL = 0
li x5, 0
vsetvli x11, x5, e8, m1

# Initialize destination scalar with a nonzero value
li x12, 123

# Execute VSAD with zero active elements
vsad x12, v1, v2
