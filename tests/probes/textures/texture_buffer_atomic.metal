// EXPECT: valid
// DISASM: OpTypeImage %uint Buffer 0 0 0 2 R32ui
// DISASM-MATCH: OpAtomicIAdd %uint
// Texture atomics on a texture_buffer lower like those of any other kind; a scalar 1u is a value for every channel.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture_buffer<uint, access::read_write> r [[texture(0)]], device float* o [[buffer(0)]]) { r.atomic_fetch_add(0u, 1u); }
