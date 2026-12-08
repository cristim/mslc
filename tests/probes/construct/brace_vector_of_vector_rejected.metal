// EXPECT: error vector initializer list needs scalar elements
// Apple: "cannot initialize a value of type 'float4' with an rvalue of type 'float2'".
kernel void k(device float4* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    out[i] = float4{float2(1), 2, 3};
}
