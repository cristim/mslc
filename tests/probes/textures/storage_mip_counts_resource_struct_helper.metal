// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// FLAG: --storage-mip-counts
// A helper reaches a texture through a resource struct, which keeps its Metal index, so the count is lowered.
// Two kernels share the helper's source and each reads its own block.
// DISASM-NOT: OpImageQueryLevels
// REFLECT: "storage_mip_counts": [{ "metal_index": 0, "push_constant_offset": 64 }],
// REFLECT: "storage_mip_counts": [{ "metal_index": 2, "push_constant_offset": 64 }, { "metal_index": 5, "push_constant_offset": 68 }],
#include <metal_stdlib>
using namespace metal;
struct Env { thread texture2d<uint, access::read_write>* t; };
uint levels(thread Env& e) { return e.t->get_num_mip_levels(); }
kernel void k1(texture2d<uint, access::read_write> a [[texture(0)]], device uint* o [[buffer(0)]]) {
  Env e;
  e.t = &a;
  o[0] = levels(e);
}
kernel void k2(texture2d<uint, access::read_write> b [[texture(5)]], texture2d<uint, access::read_write> c [[texture(2)]],
	device uint* o [[buffer(0)]]) {
  Env e;
  e.t = &b;
  o[0] = levels(e) + c.get_num_mip_levels();
}
