// EXPECT: valid
// A non-template beats a template and a template without a pack one with a pack, then the one with more
// parameters before its pack ([temp.deduct.partial]). Each loser's body refuses to be instantiated, and each
// choice is the one clang++ makes. Recursion ends in a plain overload or in if constexpr.
#include <metal_stdlib>
using namespace metal;
template <typename... Ts> uint pick(Ts... xs) { static_assert(sizeof...(Ts) != 1, "pack over one"); return 1; }
template <typename T> uint pick(T x) { return 2; }
uint pick(float x) { return 3; }

template <typename... Ts> uint head(Ts... xs) { static_assert(sizeof...(Ts) == 0, "pack over head"); return 1; }
template <typename T, typename... Ts> uint head(T x, Ts... xs) { return 2; }

template <typename T> uint same(T a, T b) { return 1; }
template <typename... Ts> uint same(Ts... xs) { static_assert(sizeof...(Ts) != 2, "pack over (T, T)"); return 2; }

uint last() { return 0; }
template <typename T, typename... Ts> uint last(T x, Ts... xs) { return uint(x) + last(xs...); }

template <typename T, typename... Ts> uint count(T x, Ts... xs) {
    if constexpr (sizeof...(xs) > 0) {
        return 1 + count(xs...);
    } else {
        return 1;
    }
}
// The fold of the template has no value for an empty pack, and the call chooses the other function.
uint total(uint x) { return x; }
template <typename T, typename... Ts> uint total(T x, Ts... xs) {
    static_assert(sizeof...(Ts) != 0, "pack over uint");
    return (xs + ...);
}
template <typename R, typename... Ts> R convert(Ts... xs) { return R((uint(xs) + ... + 0u)); }

kernel void parameter_pack_ranking(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
    o[0] = pick(1.0f) + pick(i) + pick() + pick(i, i);
    o[1] = head(i) + head(i, i) + head();
    o[2] = same(i, i) + same(i, 1.0f, 2.0f);
    o[3] = last(i, 2, 3.0f) + count(i, 2, 3.0f, true);
    o[4] = total(i) + total(i, i, i);
    o[5] = convert<uint>(i, 2) + convert<uint, int, int>(1, 2, i) + convert<uint>();
}
