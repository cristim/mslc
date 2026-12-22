// MS-07 request: line 19, result types //! std 3.1; grid 1; buffer 0 ushort 4 0x3f80; buffer 3 uint 3
template <typename T> uint kind(T) { return sizeof(T); } kernel void k(device bfloat *b [[buffer(0)]], device bfloat4 *v [[buffer(1)]], device float4 *f [[buffer(2)]], device uint *o [[buffer(3)]]) { o[0] = kind(max(b[0], b[1])); o[1] = kind(abs(b[0])); o[2] = kind(sqrt(b[0])); }
