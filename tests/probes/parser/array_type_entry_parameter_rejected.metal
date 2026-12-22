// EXPECT: error has an array type
// An array-typed parameter is a pointer in C++. It used to be bound as one element, so v[1] read a component.
using AA = float4[4];
kernel void k(constant AA v [[buffer(0)]], device float4 *o [[buffer(1)]]) { o[0] = v[1]; }
