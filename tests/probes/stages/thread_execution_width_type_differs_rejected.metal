// EXPECT: error is [[thread_execution_width]], which has to be the same type as the function's other simdgroup attributes
// MSL 5.2.3.6: the simdgroup attributes are one type.
kernel void k(device uint* o [[buffer(0)]],
              ushort l [[thread_index_in_simdgroup]],
              uint w [[thread_execution_width]])
{
    o[0] = 0;
}
