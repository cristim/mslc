// EXPECT: valid
// A template parameter named coherent keeps the word as its name, and the module its memory model.
#include <metal_stdlib>
using namespace metal;
template <typename coherent> int first(coherent x) { coherent y = x; return int(y); }
template <class T, class coherent> int second(T x, coherent y) { coherent z = y; return int(x) + int(z); }
kernel void k(device int *a [[buffer(0)]]) { a[0] = first(a[1]) + second(a[2], 1.5f); }
// DISASM: OpMemoryModel PhysicalStorageBuffer64 GLSL450
