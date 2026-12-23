// EXPECT: valid
//
// MSL 5.8.1: a computed constant with a braced initialiser, in all three spellings. The value is not in the
// constant address space its declaration names.
constant float2 v [[function_constant(0)]];
constant float4 a = { v.x, v.y, 1.0f, 2.0f };
constant float2 b { v.y, v.x };
constant float c = { v.x };
kernel void k(device float4* out [[buffer(0)]]) { out[0] = a + float4(b, c, c); }
