// EXPECT valid: a template argument buffer; t offset 0, k offset 16 size 16 type float4, encoded_length 32 alignment 16; two entries at metal_index 0 in set 1; the other Buffer gets implicit index 1
#include <metal_stdlib>
using namespace metal;
template <typename T> struct R { texture2d<T> t; vec<T, 4> k; };
fragment float4 f(constant R<float>& r, constant float& x) { return r.t.read(uint2(0)) + r.k * x; }
