// EXPECT: error argument 1 of the call to "f" cannot be converted to the parameter type float3
// MSL 2.24: no vector converts implicitly.
float f(float3 x) { return x.x; }
kernel void k(device bfloat3* a [[buffer(0)]], device float3* o [[buffer(1)]]) { o[0] = f(a[0]); }
