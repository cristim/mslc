// EXPECT: valid
// DISASM: OpEntryPoint GLCompute
#include <metal_stdlib>
using namespace metal;

[[maybe_unused]] kernel void k(device float* out [[buffer(0)]]) { out[0] = 1.0f; }
