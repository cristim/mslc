// EXPECT: valid
// Text outside an expansion stays as written: a "<" after a parameter's name compares, also where a function
// template has that name. A member named like a pack is not the pack, a local declared with parentheses hides it,
// and a fold is a statement after else and do. A template with defaults beats a pack for the arguments given.
#include <metal_stdlib>
using namespace metal;
template <typename T> uint count(T a) { return 1; }
template <typename... Ts> uint two(Ts... xs) { static_assert(sizeof...(Ts) == 4, "size"); return 4; }
template <typename... Ts> uint less(uint depth, uint lim, Ts... xs) { return two(depth < 4u, lim > (xs)...); }
template <typename... Ts> uint deep(uint depth, Ts... xs) { if (depth < 3u) return 1u; return (xs + ...); }
template <typename... Ts> uint counted(uint count, Ts... xs) {
    uint s = 0;
    for (uint i = 0; i < count; ++i) s += (xs + ...);
    return s;
}
template <typename... Ts> uint statements(bool c, Ts... xs) {
    uint s = 0;
    if (c) s = 1; else ((s = s * 10u + xs), ...);
    do ((s = s * 10u + xs), ...); while (s < 20u);
    { uint xs(5); s += xs; }
    return s;
}
template <uint... x> uint field(uint2 v) { return ((v.x * x) + ...); }
template <typename T> uint dflt(T x, uint y = 0u) { return 1u; }
template <typename... Ts> uint dflt(Ts... x) { static_assert(sizeof...(Ts) != 1, "pack over default"); return 2u; }

kernel void parameter_pack_brackets(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
    o[0] = less(i, 2u, 1u, 2u, 3u) + deep(i, 1u, 2u) + counted(i, 1u, 2u);
    o[1] = statements(false, i, 2u) + field<3, 4>(uint2(i, 1u)) + dflt(i);
}
