// EXPECT: error sizeof of this expression is not lowered
//
// A template that returns its type parameter is packed when its argument is, and the argument here is an untyped
// shift of a packed vector (Apple gives 12). The size of the auto is refused. Apple accepts this.
template <typename T> T same(T a) { return a; }

kernel void auto_packed_unknown_argument_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    packed_int3 pi = packed_int3(1);
    auto passed = same(pi << 1);
    static_assert(sizeof(passed) == 12, "packed");
    out[i] = passed.x;
}
