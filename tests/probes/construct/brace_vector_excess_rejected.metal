// EXPECT: error too many components
// Apple: "excess elements in vector initializer".
kernel void k(device float4* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = float4{1, 2, 3, 4, 5};
}
