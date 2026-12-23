// EXPECT: valid
// FLAG: --storage-mip-counts
// REFLECT: "storage_mip_counts": [{ "metal_index": 2, "push_constant_offset": 64 }, { "metal_index": 4, "push_constant_offset": 68 }]
// An element picked by a constant index has its own Metal index and count.
#include <metal_stdlib>
using namespace metal;
kernel void k(array<texture2d<uint, access::write>, 4> t [[texture(1)]], device uint* out [[buffer(0)]]) {
  out[0] = t[1].get_num_mip_levels();
  out[1] = t[3].get_num_mip_levels();
}
