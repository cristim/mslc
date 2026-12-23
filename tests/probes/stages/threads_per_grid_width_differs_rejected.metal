// EXPECT: error or a vector of the same width
// MSL 5.2.3.6: vector widths match.
kernel void k(device uint* o [[buffer(0)]],
              uint2 n [[threads_per_grid]],
              uint3 g [[threadgroup_position_in_grid]])
{
    o[0] = 0;
}
