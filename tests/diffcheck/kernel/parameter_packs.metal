// Parameter packs of function templates: fold association, side effects and short circuit in a fold, recursion,
// references and each expansion, on values from a buffer so that nothing folds away.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=16 seed=11 cases=4 elems=128

template <typename... Ts> uint sum(Ts... xs) { return (uint(xs) + ... + 0u); }
template <typename... Ts> uint subRight(Ts... xs) { return (xs - ...); }
template <typename... Ts> uint subLeft(Ts... xs) { return (... - xs); }
template <typename... Ts> uint subFrom(uint z, Ts... xs) { return (z - ... - xs); }
template <typename... Ts> uint subTo(uint z, Ts... xs) { return (xs - ... - z); }

bool record(thread uint &trace, uint x) {
    trace = trace * 31u + x;
    return (x & 3u) == 0u;
}
template <typename... Ts> bool anyOf(thread uint &trace, Ts... xs) { return (record(trace, xs) || ...); }
template <typename... Ts> bool allOf(thread uint &trace, Ts... xs) { return (... && record(trace, xs)); }
template <typename... Ts> void note(thread uint &trace, Ts... xs) { (record(trace, xs), ...); }
template <typename... Ts> void bump(thread Ts &... xs) { ((xs += 3u), ...); }

uint last() { return 7u; }
template <typename T, typename... Ts> uint last(T x, Ts... xs) { return uint(x) * 5u + last(xs...); }

template <int... Is> uint weigh(uint x) { return ((x * uint(Is)) + ... + 1u); }
template <int... Is> uint shifted(uint x) { return weigh<(Is + 1)...>(x); }

template <typename... Ts> uint braced(Ts... xs) {
    uint a[] = {(uint(xs) ^ 5u)..., 9u};
    uint s = 0u;
    for (uint j = 0u; j < uint(sizeof...(xs)) + 1u; ++j) {
        s = s * 31u + a[j];
    }
    return s;
}

kernel void parameter_packs(device const uint *in [[buffer(0)]], device uint *out [[buffer(1)]],
    uint i [[thread_position_in_grid]]) {
    uint a = in[i * 4u], b = in[i * 4u + 1u], c = in[i * 4u + 2u], d = in[i * 4u + 3u];
    device uint *o = out + i * 8u;
    o[0] = subRight(a, b, c, d) ^ (subLeft(a, b, c, d) * 3u);
    o[1] = subFrom(d, a, b, c) ^ (subTo(d, a, b, c) * 3u) ^ subFrom(a);
    uint trace = 1u;
    uint bits = anyOf(trace, a, b, c, d) ? 1u : 0u;
    bits |= allOf(trace, d, c, b) ? 2u : 0u;
    bits |= anyOf(trace) ? 4u : 0u;
    bits |= allOf(trace) ? 8u : 0u;
    note(trace, c, a);
    o[2] = trace;
    o[3] = bits;
    bump(a, b);
    bump(c);
    o[4] = sum(a, b, c) + sum() * 1000u;
    o[5] = last(a, b, c);
    o[6] = shifted<2, 4, 8>(d);
    o[7] = braced(a, b, c, d) + braced();
}
