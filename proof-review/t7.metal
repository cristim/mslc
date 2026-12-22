// EXPECT: valid, also with --mask-grid-size; a local copy and a reference-returning helper resolve to indexes 3 and 4 (offsets 64 and 68)
#include <metal_stdlib>
using namespace metal;
thread texture2d<uint, access::read_write>& same(thread texture2d<uint, access::read_write>& t) { return t; }
kernel void k(texture2d<uint, access::read_write> a [[texture(3)]], texture2d<uint, access::read_write> b [[texture(4)]], device uint* o [[buffer(0)]]) {
  texture2d<uint, access::read_write> c = a;
  o[0] = c.get_num_mip_levels(); o[1] = same(b).get_num_mip_levels();
}
