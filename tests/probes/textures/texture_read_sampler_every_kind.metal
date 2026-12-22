// EXPECT: valid
// DISASM: OpImageQuerySizeLod %v3uint
// DISASM: OpImageQuerySizeLod %uint
// DISASM: OpImageQuerySize %v3uint
// MSL 4.1 6.13 lines 11391 to 11399: the clamped read on depth, 1D, 1D array, 3D and cube textures.
#include <metal_stdlib>
using namespace metal;
constexpr sampler s(filter::nearest);
kernel void k(depth2d_array<float> d [[texture(0)]], texture1d<float> l [[texture(1)]], texture1d_array<float> la [[texture(2)]],
  texture3d<float> v [[texture(3)]], texturecube<float, access::read> c [[texture(4)]], texture3d<half, access::read_write> w [[texture(5)]],
  device float* o [[buffer(0)]], uint3 id [[thread_position_in_grid]])
{ int3 i = int3(id) - 3;
  o[id.x] = d.read(s, i.xy, id.z, int2(1, -1), 2u) + d.read(s, i.xy, id.z, i.yx) + l.read(s, i.x).x + la.read(s, i.x, id.y, 0).x
    + v.read(s, i, int3(7, -8, 0), id.x).x + v.read(s, i).x + c.read(s, i.xy, id.z, 2u).x + float(w.read(s, i, i.zyx, 0).x); }
