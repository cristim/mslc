// RUN: grid=16 local=8 cases=3
// if constexpr discards the untaken branch of a function template and of a class template member, so the recursion ends; compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
template<typename T, int N> struct Rec {
    static T run(T x) {
        if constexpr (N == 0) return x;
        else return Rec<T, N - 1>::run(x * T(2) + T(N));
    }
};
template<int N, typename T> T sum(T x) {
    if constexpr (N == 0) { return x; }
    else { return sum<N - 1>(x + T(N)); }
}
template<typename T> T pick(T x) {
    if constexpr (is_same_v<T, float>) { return x * 2.0f; }
    else if constexpr (is_integral_v<T>) { return x + T(100); }
    else { return x; }
}
template<int N> int steps(int x) {
    int r = x;
    if constexpr (N > 2) { r += 7; }
    if constexpr (N > 5) { r += 1000; } else { r *= 2; }
    return r;
}
kernel void k(device float* o [[buffer(0)]], device int* oi [[buffer(1)]], uint g [[thread_position_in_grid]]) {
    float f = float(g);
    o[g * 4 + 0] = Rec<float, 4>::run(f);
    o[g * 4 + 1] = sum<5>(f);
    o[g * 4 + 2] = pick(f) + float(pick(int(g)));
    oi[g * 2] = steps<3>(int(g)) + steps<9>(int(g));
    oi[g * 2 + 1] = int(pick(int(g)));
}
