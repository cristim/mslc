// EXPECT: valid
// A constant template parameter spelled like a function template still compares: "lim > (xs)..." has its own
// elements. The "..." of "sizeof..." is no expansion, so the list beside it is read.
#include <metal_stdlib>
using namespace metal;
namespace N {
template <typename T> uint count(T a) { return 1; }
template <int A, int B> uint m(uint x) { return x * A + B; }
}
using N::count;
template <typename... Ts> uint four(Ts... xs) { static_assert(sizeof...(Ts) == 4, "size"); return 4; }
template <typename... Ts> uint two(Ts... xs) { static_assert(sizeof...(Ts) == 2, "size"); return 2; }
template <uint count, typename... Ts> uint constant_name(uint lim, Ts... xs) {
    return four(count < 4u, lim > (xs)...);
}
template <typename... Ts> uint beside_sizeof(Ts... xs) { return two(N::m<10, 2>(1u), sizeof...(Ts)); }

kernel void parameter_pack_constant_names(device uint *o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
    o[i] = constant_name<1u>(i, 1u, 2u, 3u) + beside_sizeof(i, i);
}
