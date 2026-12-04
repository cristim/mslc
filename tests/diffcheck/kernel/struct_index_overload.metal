// RUN: grid=16 local=8 elems=256 cases=3
// Overloaded operator[] and operator() read selection and this-qualifier ranking (const, non-const,
// const constant, prvalues, conditionals, index-type overloads, class templates); compared with Apple.
#include <metal_stdlib>
using namespace metal;

struct S {
    float v[4];
    float operator[](int i) const thread { return v[i] + 100.0f; }
    thread float& operator[](int i) thread { v[i] += 200.0f; return v[i]; }
    float operator[](int i) const constant { return v[i] + 300.0f; }
};

struct Idx {
    float4 data;
    float operator[](int i) const { return data[i] + 10.0f; }
    float operator[](uint i) const { return data[i] + 20.0f; }
    float4 operator[](int2 p) const { return float4(data[p.x] + 30.0f, data[p.y] + 40.0f, 0.0f, 0.0f); }
};

template <typename T, int N>
struct TVec {
    T d[N];
    T operator[](int i) const { return d[i] + T(1); }
    thread T& operator[](int i) { d[i] += T(2); return d[i]; }
};

struct Functor {
    float bias;
    float operator()(int x) const thread { return bias + float(x) + 10.0f; }
    float operator()(int x) thread { bias += 5.0f; return bias + float(x) + 20.0f; }
    float operator()(int x) const constant { return bias + float(x) + 30.0f; }
};

const S makeConst(float x) { return S{{x, x + 1.0f, x + 2.0f, x + 3.0f}}; }
S makeMut(float x) { return S{{x, x + 1.0f, x + 2.0f, x + 3.0f}}; }
const Functor makeConstF(float x) { return Functor{x}; }

kernel void k(device float* r [[buffer(0)]], constant S& cb [[buffer(1)]], constant Functor& cf [[buffer(2)]], uint g [[thread_position_in_grid]]) {
    float base = float(g);
    S a = S{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}};
    const S cs = S{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}};
    Idx idx = Idx{float4(base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f)};
    TVec<float, 4> tv = TVec<float, 4>{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}};
    const TVec<float, 4> ctv = TVec<float, 4>{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}};
    Functor f = Functor{base + 1.0f};
    const Functor kf = Functor{base + 1.0f};

    r[g * 12 + 0] = a[1];
    r[g * 12 + 1] = a.v[1];
    r[g * 12 + 2] = cs[1];
    r[g * 12 + 3] = S{{base + 5.0f, 6.0f, 7.0f, 8.0f}}[0] + makeMut(base)[2];
    r[g * 12 + 4] = makeConst(base)[2];
    r[g * 12 + 5] = cb[int(g & 3u)];
    r[g * 12 + 6] = (0, cs)[0] + ((g & 1u) != 0u ? cs : cs)[3] + ((g & 1u) != 0u ? cs : S{{5.0f, 6.0f, 7.0f, 8.0f}})[0];
    r[g * 12 + 7] = idx[1] + idx[1u] + idx[short(2)] + idx[int2(0, 3)].x + idx[int2(0, 3)].y;
    r[g * 12 + 8] = float(sizeof(idx[0]) + sizeof(idx[int2(0, 1)]));
    r[g * 12 + 9] = tv[1] + ctv[1] + tv.d[1];
    r[g * 12 + 10] = f(3) + f.bias + kf(3) + cf(3);
    r[g * 12 + 11] = Functor{base}(2) + makeConstF(base)(2);
}
