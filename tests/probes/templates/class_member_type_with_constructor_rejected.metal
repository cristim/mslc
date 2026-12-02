// EXPECT: error a struct with a constructor and a typedef, alias or enum member is not lowered
// Refs #416: inside the struct's scope its name finds the constructor, which hides the type.
#include <metal_stdlib>
using namespace metal;
struct S { typedef float C; C v; S(C a) : v(a) {} C get() const { return v; } };
kernel void k(device float* out [[buffer(0)]]) { S s(1.0f); out[0] = s.get(); }
