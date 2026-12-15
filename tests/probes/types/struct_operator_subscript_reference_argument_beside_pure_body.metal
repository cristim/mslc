// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: an element passed by reference beside a call, on the same object, of an operator[] whose one return
// writes nothing: a member chain, a builtin, a helper by value, a conditional, a const member function. Base
// compiled these; compared with Apple by value in the diffcheck kernel.
#include <metal_stdlib>
using namespace metal;
struct In { float v[4]; };
int wrap4(int i) { return i & 3; }
struct T { In in; float v[4]; int pick(int i) const { return i & 3; }
  thread float& operator[](int i) thread { return in.v[i]; }
  thread float& operator[](uint i) thread { return v[min(int(i), 3)]; }
  thread float& operator[](short i) thread { return v[wrap4(int(i))]; }
  thread float& operator[](int2 i) thread { return v[i.x > 1 ? 3 : 0]; }
  thread float& operator[](int3 i) thread { return v[pick(i.x)]; } };
void addTo(thread float& x, float y) { x += y; }
kernel void struct_operator_subscript_reference_argument_beside_pure_body(device float* out [[buffer(0)]]) { T a = {{{1,2,3,4}}, {5,6,7,8}}; addTo(a.v[1], a[1]); addTo(a.v[1], a[9u]); addTo(a.v[1], a[short(6)]); addTo(a.v[1], a[int2(2, 0)]); addTo(a.v[1], a[int3(2, 0, 0)]); out[0] = a.v[1]; }
