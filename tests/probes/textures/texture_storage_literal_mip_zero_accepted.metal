// EXPECT: valid
// DISASM: OpImageWrite
// DISASM: OpImageRead
// DISASM-NOT: OpImageFetch
// Apple accepts a mip argument; the literal 0 is the one level a Vulkan storage image view has.
#include <metal_stdlib>
using namespace metal;
kernel void hit(texture2d<float, access::write> w [[texture(0)]],
  texture2d<float, access::read_write> rw [[texture(1)]],
  texture2d_array<uint, access::write> wa [[texture(2)]],
  texturecube<float, access::write> wc [[texture(3)]],
  texture3d<float, access::write> w3 [[texture(4)]],
  device float4* o [[buffer(0)]], uint3 t [[thread_position_in_grid]]) {
  w.write(float4(1), t.xy, 0);
  wa.write(uint4(1), t.xy, t.z, 0u);
  wc.write(float4(1), t.xy, t.z, 0);
  w3.write(float4(1), t, 0);
  o[0] = rw.read(t.xy, 0);
  rw.write(float4(2), t.xy, 0);
  o[1].x = w.get_width(0) + rw.get_height(0) + w3.get_depth(0);
}
