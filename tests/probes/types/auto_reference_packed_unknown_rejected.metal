// EXPECT: error sizeof of this expression is not lowered
//
// A const reference to a member of a member function's result: the place is not typed without evaluating the call,
// so whether the reference names a packed vector is not known (it does: Apple gives 12). Its size is refused. Apple
// accepts this.
struct P { packed_float3 p; float3 v; };
struct M { P s; P get() { return s; } };

kernel void auto_reference_packed_unknown_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    M m;
    m.s.p = packed_float3(1.0f);
    const thread auto &r = m.get().p;
    static_assert(sizeof(r) == 12, "packed");
    out[i] = r.x;
}
