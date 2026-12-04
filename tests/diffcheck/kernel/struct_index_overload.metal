// RUN: grid=16 local=8 elems=320 cases=3
// Overloaded operator[] and operator() read selection, this-qualifier ranking (const, non-const,
// const constant, const fields, prvalues from overloaded/template/operator calls, evaluation order,
// comma/conditional receivers, index-type overloads, class templates); compared with Apple.
#include <metal_stdlib>
using namespace metal;

struct S {
    float v[4];
    float operator[](int i) const thread { return v[i] + 100.0f; }
    thread float& operator[](int i) thread { v[i] += 200.0f; return v[i]; }
    float operator[](int i) const constant { return v[i] + 300.0f; }
    float operator()(int x) const thread { return v[0] + float(x) + 10.0f; }
    float operator()(int x) thread { v[0] += 5.0f; return v[0] + float(x) + 20.0f; }
    float operator()(int x) const constant { return v[0] + float(x) + 30.0f; }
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

struct PickF {
    float base;
    const S operator()(int k) const { return S{{base + float(k), 2.0f, 3.0f, 4.0f}}; }
    S operator()(float k) const { return S{{base + k, 2.0f, 3.0f, 4.0f}}; }
};

struct Outer {
    float base;
    const S operator[](int i) const { return S{{base + float(i), 2.0f, 3.0f, 4.0f}}; }
    S operator[](uint i) const { return S{{base + float(i), 2.0f, 3.0f, 4.0f}}; }
    const S operator+(int k) const { return S{{base + float(k), 2.0f, 3.0f, 4.0f}}; }
    S operator+(float k) const { return S{{base + k, 2.0f, 3.0f, 4.0f}}; }
};

struct COuter { const S c; };

const S makeConst(float x) { return S{{x, x + 1.0f, x + 2.0f, x + 3.0f}}; }
S makeMut(float x) { return S{{x, x + 1.0f, x + 2.0f, x + 3.0f}}; }
const S pick(int k, float x) { return S{{x + float(k), 2.0f, 3.0f, 4.0f}}; }
S pick(float k, float x) { return S{{x + k, 2.0f, 3.0f, 4.0f}}; }
template <typename T> const S makeConstT(T x) { return S{{float(x), 2.0f, 3.0f, 4.0f}}; }
COuter makeCOuter(float x) { return COuter{S{{x, x + 1.0f, x + 2.0f, x + 3.0f}}}; }
S makeAt(int k, float x) { return S{{x + float(k) * 10.0f, 2.0f, 3.0f, 4.0f}}; }
int bump(thread int& i) { i += 1; return 0; }

kernel void k(device float* r [[buffer(0)]], constant S& cb [[buffer(1)]], uint g [[thread_position_in_grid]]) {
    float base = float(g);
    S a = S{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}};
    const S cs = S{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}};
    Idx idx = Idx{float4(base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f)};
    TVec<float, 4> tv = TVec<float, 4>{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}};
    const TVec<float, 4> ctv = TVec<float, 4>{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}};
    PickF pf = PickF{base};
    Outer out = Outer{base};
    COuter co = COuter{S{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}}};

    r[g * 16 + 0] = a[1];
    r[g * 16 + 1] = a.v[1];
    r[g * 16 + 2] = cs[1];
    r[g * 16 + 3] = S{{base + 5.0f, 6.0f, 7.0f, 8.0f}}[0] + makeMut(base)[2];
    r[g * 16 + 4] = makeConst(base)[2];
    r[g * 16 + 5] = cb[int(g & 3u)];
    r[g * 16 + 6] = (0, a)[0] + (0, makeMut(base))[0] + ((g & 1u) != 0u ? a : S{{5.0f, 6.0f, 7.0f, 8.0f}})[0];
    r[g * 16 + 7] = (0, cs)[0] + ((g & 1u) != 0u ? cs : cs)[3] + ((g & 1u) != 0u ? cs : S{{5.0f, 6.0f, 7.0f, 8.0f}})[0];
    r[g * 16 + 8] = idx[1] + idx[1u] + idx[short(2)] + idx[int2(0, 3)].x + idx[int2(0, 3)].y;
    r[g * 16 + 9] = float(sizeof(idx[0]) + sizeof(idx[int2(0, 1)]));
    r[g * 16 + 10] = tv[1] + ctv[1] + tv.d[1];
    r[g * 16 + 11] = a(3) + a.v[0] + cs(3) + cb(3) + S{{base, 1, 2, 3}}(2) + makeConst(base)(2);
    r[g * 16 + 12] = pick(1, base)[0] + pick(1.0f, base)[0] + pf(1)[0] + pf(1.0f)[0];
    r[g * 16 + 13] = (out + 1)[0] + (out + 1.0f)[0] + out[0][0] + out[0u][0] + makeConstT(base)[0];
    r[g * 16 + 14] = co.c[0] + co.c(1) + makeCOuter(base).c[0];
    int seq = 0;
    float sv = makeAt(seq, base)[bump(seq)];
    r[g * 16 + 15] = sv + float(seq);
}
