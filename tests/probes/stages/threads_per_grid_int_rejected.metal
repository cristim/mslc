// EXPECT: error which is not valid for [[threads_per_grid]]
// MSL 5.2.3.6: uint or ushort only.
kernel void k(device uint* o [[buffer(0)]],
              int n [[threads_per_grid]])
{
    o[0] = 0;
}
