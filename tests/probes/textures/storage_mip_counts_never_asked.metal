// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// FLAG: --storage-mip-counts
// An entry point that never asks for a storage texture's count has no block for it. A sampled texture's count
// is still queried from the image.
// DISASM: OpImageQueryLevels
// DISASM-NOT: PushConstant
// REFLECT-NOT: storage_mip_counts
// REFLECT-NOT: texture_flags
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::write> a [[texture(0)]], texture2d<float> b [[texture(1)]], uint2 g [[thread_position_in_grid]]) {
  a.write(uint4(b.get_num_mip_levels()), g);
}
