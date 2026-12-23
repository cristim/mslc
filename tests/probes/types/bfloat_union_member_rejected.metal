// EXPECT: error a bfloat member of an anonymous union is not lowered yet
// Not lowered (known-issues.md).
struct S { union { bfloat a; ushort b; }; };
kernel void k(device float* o [[buffer(0)]], device const S* s [[buffer(1)]]) { o[0] = s[0].a; }
