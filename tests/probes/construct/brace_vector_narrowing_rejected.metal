// EXPECT: error a narrowing initializer list conversion requires a supported constant expression
// Apple: "non-constant-expression cannot be narrowed from type 'int' to 'float' in initializer list".
kernel void k(device float4* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    int n = int(i);
    out[i] = float4{1, 2, 3, n};
}
