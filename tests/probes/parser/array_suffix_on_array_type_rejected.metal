// EXPECT: error has an array type
// "v" is a pointer to float4[4]; taking it for a pointer to float4 would make v[i][1] a component of element i.
using AA = float4[4];
kernel void k(constant AA v[] [[buffer(0)]], device float4 *o [[buffer(1)]]) { o[0] = v[1][1]; }
