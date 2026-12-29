// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// REFLECT: "requires": [ "buffer_memory", "resource_heap" ]
// DISASM: DescriptorSet 2
// DISASM: NonUniform
// DISASM: OpStore
#include <metal_stdlib>
using namespace metal;

struct Leaf { texture2d<float> texture; sampler sampling; };
struct Root { constant Leaf *leaf; array<texture2d<float>, 64> textures; };

kernel void tier2(constant Root &root [[buffer(0)]], device float4 *out [[buffer(1)]],
    uint id [[thread_position_in_grid]]) {
    out[id] = root.leaf->texture.sample(root.leaf->sampling, float2(0.5), level(0))
        + root.textures[id & 63].read(uint2(0));
}

kernel void copyHandles(device Leaf &destination [[buffer(0)]], constant Leaf &source [[buffer(1)]]) {
    destination.texture = source.texture;
    destination.sampling = source.sampling;
}
