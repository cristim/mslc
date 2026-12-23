// EXPECT: valid
// MSL is C++17 (specification 1.5): the four fold forms associate as C++ says ([temp.variadic]), an empty pack
// gives the unary && true and || false, and a binary fold its initial value. Every value is clang++'s.
#include <metal_stdlib>
using namespace metal;
template <int... Is> void folds() {
    static_assert(sizeof...(Is) == 3, "size");
    static_assert((Is - ...) == 12, "unary right");
    static_assert((... - Is) == 2, "unary left");
    static_assert((Is - ... - 100) == -88, "binary right");
    static_assert((100 - ... - Is) == 82, "binary left");
}
template <int... Is> void sums() {
    static_assert((Is + ... + 7) == 7 && (7 + ... + Is) == 7, "binary of an empty pack");
    static_assert(sizeof...(Is) == 0, "size of an empty pack");
}
template <bool... Bs> void emptyBools() {
    static_assert((Bs && ...), "&& of an empty pack");
    static_assert(!(... || Bs), "|| of an empty pack");
}
template <bool... Bs> void someBools() {
    static_assert(!(Bs && ...), "&&");
    static_assert((... || Bs), "||");
}
template <int N> uint weigh(uint x) { return x * N; }
template <int A, int B, int C> uint weigh3(uint x) { return x * (A * 100 + B * 10 + C); }
template <int... Is> uint fwd(uint x) {
    static_assert(sizeof...(Is) == 2, "size");
    return weigh3<(Is + 1)..., 7>(x) + (weigh<Is>(x) + ...);
}
kernel void parameter_pack_value_folds(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
    folds<10, 3, 5>();
    sums<>();
    emptyBools<>();
    someBools<true, false>();
    o[i] = fwd<1, 2>(i);
}
