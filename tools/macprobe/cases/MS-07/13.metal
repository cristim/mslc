// MS-07 request: line 13, bfloat //! std 3.1
template <typename T> uint kind(T) { return sizeof(T); } kernel void k(device bfloat *b [[buffer(0)]], device bfloat4 *v [[buffer(1)]], device float4 *f [[buffer(2)]], device uint *o [[buffer(3)]]) { bfloat r = clamp(b[0], b[1], b[2]); b[2] = r; }
