// EXPECT: error an element of a texture array picked by a constant index
// FLAG: --storage-mip-counts
// Each element has a count of its own, so a run-time index must not be answered with the first element's.
#include <metal_stdlib>
using namespace metal;
kernel void k(array<texture2d<uint, access::write>, 4> t [[texture(0)]], device uint* out [[buffer(0)]],
              uint i [[thread_position_in_grid]]) {
  out[i] = t[i & 3].get_num_mip_levels();
}
