// EXPECT: error which is not lowered
// Refs #470: (a += b) += c on a returned reference; Apple accepts it, mslc diagnoses it rather than writing onto a copy.
struct S { float v; thread S& operator+=(float d) thread { v += d; return *this; } };
kernel void struct_operator_subscript_write_compound_chain_rejected(device float* out [[buffer(0)]]) { S a = {1}; (a += 1.0f) += 2.0f; out[0] = a.v; }
