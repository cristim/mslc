// EXPECT: valid
// FLAG: --stage
// FLAG: kernel
// An entry point --stage leaves out takes a struct with an int member, which is an error only where it is compiled.
// DISASM: OpEntryPoint GLCompute
// DISASM-NOT: OpEntryPoint Fragment
using namespace metal;
struct R { texture2d<float> t; int c; };
fragment float4 f(R r) { return r.t.read(uint2(0)); }
kernel void k(device float* o [[buffer(0)]]) { o[0] = 1; }
