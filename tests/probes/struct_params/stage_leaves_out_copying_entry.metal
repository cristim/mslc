// EXPECT: valid
// FLAG: --stage
// FLAG: kernel
// An entry point --stage leaves out copies its struct, which is an error only where it is compiled.
// DISASM: OpEntryPoint GLCompute
// DISASM-NOT: OpEntryPoint Fragment
using namespace metal;
struct M { texture2d<float> t; sampler s; };
fragment float4 f(float4 p [[position]], M m) { M n = m; return n.t.sample(n.s, p.xy); }
kernel void k(device float* o [[buffer(0)]]) { o[0] = 1; }
