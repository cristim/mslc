// EXPECT: error is a function constant or a constant derived from one, which mslc does not bind to a reference yet
constant float4 v [[function_constant(0)]];
constant float4 d = v * 2.0f;
static float4 a(constant float4& r) { return r; }
kernel void k(device float4* out [[buffer(0)]]) { out[0] = a(d); }
