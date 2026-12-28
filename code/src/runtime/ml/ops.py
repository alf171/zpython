
class Ops(Enum):
    # 0–9: Graph
    BUFFER = 0
    NOOP = 1
    ADD = 2
    SUB = 3
    MUL = 4
    DIV = 5
    MATMUL = 6
    TILE_MATMUL = 7
    EXP = 10
    SQRT = 11
    SUM = 12
    MAX = 13
    ARGMAX = 14
    POW = 15
    BROADCAST = 16
    TRANSPOSE = 17
    WHERE = 18
    GT = 19
    GE = 20
    LT = 21
    LE = 22
    EQ = 23
    NE = 24
    # 10–19: Elementwise math
    ADD = 10
    SUB = 11
    MUL = 12
    DIV = 13
    POW = 14
    EXP = 15
    SQRT = 16
    # 20–29: Matrix operations
    MATMUL = 20
    TILE_MATMUL = 21
    # 30–39: Reductions
    SUM = 30
    MAX = 31
    ARGMAX = 32
    # 40–49: Views
    BROADCAST = 40
    TRANSPOSE = 41
    RESHAPE = 42
    # 50–59: Comparisons and selection
    GT = 50
    GE = 51
    LT = 52
    LE = 53
    EQ = 54
    NE = 55
    WHERE = 56
