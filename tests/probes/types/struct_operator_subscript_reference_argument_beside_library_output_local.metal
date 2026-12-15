// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: modf, frexp and sincos in the operator[] body store to a local, or to a member the copied-in place
// does not lie in, so the copy back loses nothing. Base compiled these. Apple GPU: out[0] is 20; also compared
// in the diffcheck kernel.
#include <metal_stdlib>
using namespace metal;
struct T { float v[4]; float whole;
  thread float& operator[](int i) thread { float ip; float fr = modf(2.5f + float(i), ip); return v[int(ip + fr) & 3]; }
  thread float& operator[](uint i) thread { int e; float m = frexp(8.0f * float(i + 1), e); return v[(e + int(m)) & 3]; }
  thread float& operator[](short i) thread { float c; float s = sincos(float(i), c); return v[int(s + c + 2.0f) & 3]; }
  thread float& operator[](int2 i) thread { float fr = modf(2.5f + float(i.x), whole); return v[int(whole + fr) & 3]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_library_output_local(device float* out [[buffer(0)]]) { T a = {{1,2,3,4}, 0}; addTo(a.v[1], a[1]); addTo(a.v[1], a[1u]); addTo(a.v[1], a[short(1)]); addTo(a.v[1], a[int2(1, 0)]); out[0] = a.v[1]; }
