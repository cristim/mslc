// EXPECT: error describes the grid of a kernel's [[stage_in]] data
// MSL 5.2.3.6: it belongs to kernel [[stage_in]], which mslc does not lower.
kernel void k(device uint* o [[buffer(0)]],
              uint2 g [[grid_origin]])
{
    o[0] = 0;
}
