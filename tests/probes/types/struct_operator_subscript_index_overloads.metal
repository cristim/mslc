// EXPECT: valid
// DISASM: OpFunctionCall
// Refs #470: index-type overloads (int, uint, int2, short promotion), sizeof on overloaded operator[], and class templates.
#include <metal_stdlib>
using namespace metal;

struct Idx {
    float4 data;
    float operator[](int i) const { return data[i] + 10.0f; }
    float operator[](uint i) const { return data[i] + 20.0f; }
    float4 operator[](int2 p) const { return float4(data[p.x] + 30.0f, data[p.y] + 40.0f, 0.0f, 0.0f); }
};

template <typename T, int N>
struct TVec {
    T v[N];
    T operator[](int i) const { return v[i] + T(1); }
    thread T& operator[](int i) { v[i] += T(2); return v[i]; }
};

struct Diff {
    float4 data;
    float operator[](int i) const { return data[i]; }
    float4 operator[](uint i) const { return data + float(i); }
};

kernel void struct_operator_subscript_index_overloads(device float* out [[buffer(0)]]) {
    Idx idx = Idx{float4(1.0f, 2.0f, 3.0f, 4.0f)};
    Diff diff = Diff{float4(1.0f, 2.0f, 3.0f, 4.0f)};
    TVec<float, 4> tv = TVec<float, 4>{{1.0f, 2.0f, 3.0f, 4.0f}};
    const TVec<float, 4> ctv = TVec<float, 4>{{1.0f, 2.0f, 3.0f, 4.0f}};
    out[0] = idx[0] + idx[1u] + idx[short(2)] + idx[int2(0, 3)].x + idx[int2(0, 3)].y;
    out[1] = float(sizeof(idx[0]) + sizeof(idx[int2(0, 1)]) + sizeof(diff[0]) + sizeof(diff[1u]));
    out[2] = tv[1] + ctv[1] + tv.v[1];
}
