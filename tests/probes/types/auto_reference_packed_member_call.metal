// EXPECT: valid
//
// A const reference to a packed member of a member function's result is packed: Apple gives 12.
struct P { packed_float3 p; float3 v; };
struct M { P s; P get() { return s; } };

kernel void auto_reference_packed_member_call(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    M m;
    m.s.p = packed_float3(1.0f);
    const thread auto &r = m.get().p;
    static_assert(sizeof(r) == 12, "packed");
    out[i] = r.x;
}
