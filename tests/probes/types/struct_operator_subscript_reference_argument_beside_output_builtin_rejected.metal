// EXPECT: error another argument reads or writes the same storage
// Refs #470: the operator[] body calls sincos, which stores to the member element given as its output; Apple
// accepts it, mslc diagnoses it (base lost the store silently).
#include <metal_stdlib>
using namespace metal;
struct W { float v[4]; float s; thread float& operator[](int i) thread { s = sincos(s, v[1]); return v[i]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_output_builtin_rejected(device float* out [[buffer(0)]]) { W w = {{1,2,3,4}, 0.5f}; addTo(w.v[1], w[2]); out[0] = w.v[1]; }
