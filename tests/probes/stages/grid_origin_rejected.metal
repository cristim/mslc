// EXPECT: error which is not passed to mslc's modules yet
// MSL 5.2.3.6: it reads the stage-in region, which mslc's modules are not given.
kernel void k(device uint* o [[buffer(0)]],
              uint2 g [[grid_origin]])
{
    o[0] = 0;
}
