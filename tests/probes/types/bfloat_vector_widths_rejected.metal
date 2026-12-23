// EXPECT: error the operands of an operator are vectors of different widths
// MSL 2.24, 3.1.
kernel void k(device float3* a [[buffer(0)]], device half3* h [[buffer(1)]]) { bfloat3 v = {}; bfloat2 w = {}; v = v + w; }
