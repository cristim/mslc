// EXPECT: error another argument reads or writes the same storage
// Refs #470: a local that hides the member only inside its block: the write after the block is to the member the
// copied-in place is; Apple accepts it, mslc diagnoses it.
struct S { float v[4]; float n; thread float& operator[](int i) thread { { float n = 2.0f; n += 1.0f; } n += 1.0f; return v[i & 3]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_block_local_rejected(device float* out [[buffer(0)]]) { S a = {{1,2,3,4}, 0}; addTo(a.n, a[2]); out[0] = a.n; }
