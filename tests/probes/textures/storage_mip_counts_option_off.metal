// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// Without --storage-mip-counts the count of a write or read_write texture stays the constant 1 and there is no
// push constant (known-issues.md, "Storage-texture mips").
// DISASM-NOT: PushConstant
// DISASM-NOT: OpImageQueryLevels
// DISASM: %uint_1 = OpConstant %uint 1
// REFLECT-NOT: storage_mip_counts
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::write> a [[texture(0)]], device uint* out [[buffer(0)]]) {
  out[0] = a.get_num_mip_levels();
}
