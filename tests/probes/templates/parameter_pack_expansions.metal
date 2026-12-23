// EXPECT: valid
// A pattern followed by "..." is written once per element, in a call's arguments, a construction, a braced
// list, a template argument list and the parameter list, with references and address spaces; text that names no
// pack is repeated as it is. A local that hides the pack's name in an inner block is not expanded.
#include <metal_stdlib>
using namespace metal;
uint add4(uint a, uint b, uint c, uint d) { return a + 10 * b + 100 * c + 1000 * d; }
uint noArgs() { return 0; }
template <typename T, typename U> struct Two { T a; U b; };
template <typename... Ts> uint pairSize() {
    Two<Ts...> two;
    return sizeof(two);
}
template <typename... Ts> void bump(thread Ts &... xs) { ((xs += 1), ...); }
template <typename... Ts> uint fromDevice(device Ts *... ps) { return (uint(*ps) + ... + 0u); }
template <typename... Ts> uint expand(Ts... xs) {
    uint a[] = {uint(xs)..., 9};
    uint4 v = uint4(xs..., 2, 3);
    uint s = add4(1, (uint(xs) * 2)..., 3);
    {
        uint xs = 100;
        s += xs;
    }
    static_assert(sizeof...(xs) == 2, "size");
    return s + a[0] + a[2] + v.x + v.w;
}
template <typename... Ts> uint nothing(Ts... xs) { return noArgs(xs...) + sizeof...(Ts); }
template <typename... Ts> uint nested(Ts... xs) { return add4(add4(xs..., 1, 2) + xs..., 3, 4); }

kernel void parameter_pack_expansions(device uint *o [[buffer(0)]], device int *p [[buffer(1)]],
    uint i [[thread_position_in_grid]]) {
    uint u = i;
    float f = 1.0f;
    bump(u, f);
    o[0] = expand(u, f);
    o[1] = nothing();
    o[2] = nested(u, f);
    o[3] = pairSize<uint, uint>() + fromDevice(o, p) + fromDevice();
}
