// MS-07 request: line 14, bfloat //! std 3.1
template <typename T> uint kind(T) { return sizeof(T); } kernel void k(device bfloat *b [[buffer(0)]], device bfloat4 *v [[buffer(1)]], device float4 *f [[buffer(2)]], device uint *o [[buffer(3)]]) { bfloat4 r = clamp(v[0], v[1], v[2]); v[2] = r; }
