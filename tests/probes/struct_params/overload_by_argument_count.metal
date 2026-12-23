// EXPECT: valid
// A struct overload is not flattened into the signature of the other overload, which the two-argument call takes.
// DISASM: OpConstant %float 7
#include <metal_stdlib>
using namespace metal;
struct S { device float* p; device float* q; };
float g(S s) { return s.p[0] * s.q[0]; }
float g(device float* p, const device float* q) { return 7.0f; }
kernel void k(device float* o [[buffer(0)]], device float* i [[buffer(1)]]) { o[0] = g(o, i); }
