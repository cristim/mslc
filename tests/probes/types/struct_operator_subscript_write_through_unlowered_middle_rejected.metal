// EXPECT: error the object is what a call returns by reference
// Refs #470: g[0][1][0] = x where the middle operator[] has a branching return: it stays a call, whose result mslc
// reads as a copy, so the write is diagnosed rather than lost. Apple accepts it.
struct Row { float c[2]; thread float& operator[](int j) thread { return c[j]; } };
struct M { Row rows[2]; thread Row& operator[](int i) thread { if (i > 0) { return rows[1]; } return rows[0]; } };
struct G { M ms[2]; thread M& operator[](int i) thread { return ms[i]; } };
kernel void struct_operator_subscript_write_through_unlowered_middle_rejected(device float* out [[buffer(0)]]) { G g = {}; g[0][1][0] = 9.0f; out[0] = g.ms[0].rows[1].c[0]; }
