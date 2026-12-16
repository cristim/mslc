// EXPECT: error sizeof of this expression is not lowered
//
// A packed_float3 and a float3 are two types for one type parameter. Apple: "no matching function for call to
// 'same'".
template <typename X> X same(X a, X b) { return a; }

kernel void sizeof_template_call_packed_mismatch_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    packed_float3 pk = packed_float3(1.0f);
    float3 v = float3(1.0f);
    static_assert(sizeof(same(pk, v)) == 12, "packed and unpacked");
    out[i] = pk.x + v.x;
}
