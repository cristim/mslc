// EXPECT: valid
// MSL 2.12.1.3, C++17: array<T, N> is a class, so beside "uint (&)[3]" an array<uint, 3> takes the array<> overload.
// DISASM: OpConstant %int 22
// DISASM-NOT: OpConstant %int 33
#include <metal_stdlib>
using namespace metal;
static uint f(thread uint (&a)[3]) { return 33; }
static uint f(thread array<uint, 3> &a) { return 22; }
kernel void k(device uint *o [[buffer(0)]]) { array<uint, 3> x = { { 1, 2, 3 } }; o[0] = f(x); }
