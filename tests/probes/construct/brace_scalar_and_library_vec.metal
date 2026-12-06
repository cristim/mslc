// EXPECT: valid
// RUN: grid=8 local=8 cases=2
// DISASM: OpCompositeConstruct %v4float
// Scalar braces (int{}, int{5}, short{3}, unsigned{5}) and the library spelling vec<T, N>{...}, with the
// namespace-qualified form and an empty list.
#include <metal_stdlib>
using namespace metal;
kernel void brace_scalar_and_library_vec(device float4* out [[buffer(0)]], device const float* in [[buffer(1)]],
                                         uint i [[thread_position_in_grid]])
{
    int a = int{};
    int b = int{5};
    short c = short{3};
    uint d = unsigned{7};
    vec<float, 4> v = vec<float, 4>{in[i], 2, 3};
    metal::vec<float, 2> w = metal::vec<float, 2>{1};
    vec<half, 2> h = vec<half, 2>{};
    out[i] = v + float4(w, float(h.x), float(h.y)) + float4(float(a + b + c), float(d), 0, 0);
}
