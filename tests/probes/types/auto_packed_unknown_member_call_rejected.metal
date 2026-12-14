// EXPECT: error sizeof of this expression is not lowered
//
// A member function's result is not typed without evaluating the call, so an auto initialised with it may be packed
// (here it is: Apple gives 12). The size is refused. Apple accepts this.
struct M { packed_float3 p; packed_float3 get() { return p; } };

kernel void auto_packed_unknown_member_call_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    M m;
    m.p = packed_float3(1.0f);
    auto got = m.get();
    static_assert(sizeof(got) == 12, "packed");
    out[i] = got.x;
}
