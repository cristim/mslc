// EXPECT: error which has to have the same element type as the function's thread_position_in_grid and threads_per_grid
// MSL 5.2.3.6: the grid size and the thread position in the grid are one type.
kernel void k(device uint* o [[buffer(0)]],
              ushort n [[threads_per_grid]],
              uint p [[thread_position_in_grid]])
{
    o[0] = 0;
}
