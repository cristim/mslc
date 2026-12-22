// EXPECT: valid
//
// An auto of a member function that returns a packed vector is packed: Apple gives 12.
struct M { packed_float3 p; packed_float3 get() { return p; } };

kernel void auto_packed_member_call(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    M m;
    m.p = packed_float3(1.0f);
    auto got = m.get();
    static_assert(sizeof(got) == 12, "packed");
    out[i] = got.x;
}
