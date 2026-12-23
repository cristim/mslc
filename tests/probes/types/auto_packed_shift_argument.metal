// EXPECT: valid
//
// A template returning its type parameter deduces packed_int3 from pi << 1 (calledType since #257),
// so sizeof(passed) is 12.
template <typename T> T same(T a) { return a; }

kernel void auto_packed_unknown_argument_rejected(device float *out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    packed_int3 pi = packed_int3(1);
    auto passed = same(pi << 1);
    static_assert(sizeof(passed) == 12, "packed");
    out[i] = passed.x;
}
