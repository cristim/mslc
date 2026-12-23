// RUN: grid=16 local=8 elems=400 cases=3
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
    thread T& operator[](int i) thread { d[i] += T(2); return d[i]; }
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

struct SingleSub {
    float v[4];
    float operator[](int i) const thread { return v[i] + 30.0f; }
};
struct CSub {
    float v[4];
    float operator[](int i) const thread { return v[i] + 10.0f; }
    float operator[](uint i) const thread { return v[i] + 20.0f; }
};
struct WArr { CSub arr[2]; };
struct InWrap { CSub in; };
struct MSub {
    float v[4];
    thread float& operator[](int i) thread { v[i] += 50.0f; return v[i]; }
    thread float& operator[](uint i) thread { v[i] += 60.0f; return v[i]; }
};
struct MW { MSub in; };
struct CCSub {
    float v[4];
    float operator[](int i) const constant { return v[i] + 10.0f; }
    float operator[](uint i) const constant { return v[i] + 20.0f; }
};

kernel void k(device float* r [[buffer(0)]], constant S& cb [[buffer(1)]], constant CCSub* cptr [[buffer(2)]], constant CCSub& cb0 [[buffer(3)]], constant CCSub& cb1 [[buffer(4)]], uint g [[thread_position_in_grid]]) {
    float base = float(g);
    S a = S{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}};
    const S cs = S{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}};
    Idx idx = Idx{float4(base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f)};
    TVec<float, 4> tv = TVec<float, 4>{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}};
    const TVec<float, 4> ctv = TVec<float, 4>{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}};
    PickF pf = PickF{base};
    Outer out = Outer{base};
    COuter co = COuter{S{{base + 1.0f, base + 2.0f, base + 3.0f, base + 4.0f}}};

    r[g * 25 + 0] = a[1];
    r[g * 25 + 1] = a.v[1];
    r[g * 25 + 2] = cs[1];
    r[g * 25 + 3] = S{{base + 5.0f, 6.0f, 7.0f, 8.0f}}[0] + makeMut(base)[2];
    r[g * 25 + 4] = makeConst(base)[2];
    r[g * 25 + 5] = cb[int(g & 3u)];
    r[g * 25 + 6] = (0, a)[0] + (0, makeMut(base))[0] + ((g & 1u) != 0u ? a : S{{5.0f, 6.0f, 7.0f, 8.0f}})[0];
    r[g * 25 + 7] = (0, cs)[0] + ((g & 1u) != 0u ? cs : cs)[3] + ((g & 1u) != 0u ? cs : S{{5.0f, 6.0f, 7.0f, 8.0f}})[0];
    r[g * 25 + 8] = idx[1] + idx[1u] + idx[short(2)] + idx[int2(0, 3)].x + idx[int2(0, 3)].y;
    r[g * 25 + 9] = float(sizeof(idx[0]) + sizeof(idx[int2(0, 1)]));
    r[g * 25 + 10] = tv[1] + ctv[1] + tv.d[1];
    r[g * 25 + 11] = a(3) + a.v[0] + cs(3) + cb(3) + S{{base, 1, 2, 3}}(2) + makeConst(base)(2);
    r[g * 25 + 12] = pick(1, base)[0] + pick(1.0f, base)[0] + pf(1)[0] + pf(1.0f)[0];
    r[g * 25 + 13] = (out + 1)[0] + (out + 1.0f)[0] + out[0][0] + out[0u][0] + makeConstT(base)[0];
    r[g * 25 + 14] = co.c[0] + co.c(1) + makeCOuter(base).c[0];
    int seq = 0;
    float sv = makeAt(seq, base)[bump(seq)];
    r[g * 25 + 15] = sv + float(seq);

    SingleSub ssarr[2] = { SingleSub{{base + 2.0f, 3.0f, 4.0f, 5.0f}}, SingleSub{{base + 11.0f, 12.0f, 13.0f, 14.0f}} };
    CSub carr[2] = { CSub{{base + 2.0f, 3.0f, 4.0f, 5.0f}}, CSub{{base + 11.0f, 12.0f, 13.0f, 14.0f}} };
    WArr warr = WArr{{ CSub{{base + 2.0f, 3.0f, 4.0f, 5.0f}}, CSub{{base + 11.0f, 12.0f, 13.0f, 14.0f}} }};
    InWrap iarr[2] = { InWrap{CSub{{base + 2.0f, 3.0f, 4.0f, 5.0f}}}, InWrap{CSub{{base + 11.0f, 12.0f, 13.0f, 14.0f}}} };
    int i0 = 0; int i1 = 0; int i2 = 0; int i3 = 0; int i4 = 0; int i5 = 0; int i6 = 0;
    float s1 = ssarr[i0][bump(i0)];
    float c1 = carr[i1][bump(i1)];
    float c2 = warr.arr[i2][bump(i2)];
    float c3 = iarr[i3].in[bump(i3)];
    r[g * 25 + 16] = s1 + float(i0) + c1 + float(i1) + c2 + float(i2) + c3 + float(i3);
    float c4 = cptr[i4][bump(i4)];
    r[g * 25 + 17] = c4 + float(i4);
    float c5 = carr[i5][i5++];
    r[g * 25 + 18] = c5 + float(i5);
    MSub marr[2] = { MSub{{base + 2.0f, 3.0f, 4.0f, 5.0f}}, MSub{{base + 11.0f, 12.0f, 13.0f, 14.0f}} };
    float mv = marr[i6][i6++];
    r[g * 25 + 19] = mv + marr[0].v[0] * 2.0f + marr[1].v[0] + float(i6);

    const CSub cs0 = CSub{{base + 2.0f, 3.0f, 4.0f, 5.0f}};
    const CSub cs1 = CSub{{base + 51.0f, 52.0f, 53.0f, 54.0f}};
    int q1 = 0; int q2 = 0; int q3 = 0; int q4 = 0;
    float qc1 = (q1 == 0 ? cs0 : cs1)[bump(q1)];
    float qc2 = (q2 == 0 ? carr[0] : carr[1])[bump(q2)];
    float qc3 = (q3 == 0 ? cb0 : cb1)[bump(q3)];
    float qc4 = (q4 == 0 ? iarr[0] : iarr[1]).in[bump(q4)];
    r[g * 25 + 20] = qc1 + float(q1) + qc2 + float(q2);
    r[g * 25 + 21] = qc3 + float(q3) + qc4 + float(q4);

    MSub m0 = MSub{{base + 2.0f, 3.0f, 4.0f, 5.0f}};
    MSub m1 = MSub{{base + 51.0f, 52.0f, 53.0f, 54.0f}};
    MW mw0 = MW{MSub{{base + 2.0f, 3.0f, 4.0f, 5.0f}}};
    MW mw1 = MW{MSub{{base + 51.0f, 52.0f, 53.0f, 54.0f}}};
    int q5 = 0; int q7 = 0;
    float qm1 = (q5 == 0 ? m0 : m1)[bump(q5)];
    float qm3 = (q7 == 0 ? mw0 : mw1).in[q7++];
    r[g * 25 + 22] = qm1 + m0.v[0] * 2.0f + m1.v[0] + float(q5) + qm3 + mw0.in.v[0] * 3.0f + mw1.in.v[0] + float(q7);

    MSub marr2[2] = { MSub{{base + 2.0f, 3.0f, 4.0f, 5.0f}}, MSub{{base + 51.0f, 52.0f, 53.0f, 54.0f}} };
    int q6 = 0;
    float qm2 = (q6 == 0 ? marr2[0] : marr2[1])[q6++];
    r[g * 25 + 23] = qm2 + marr2[0].v[0] * 2.0f + marr2[1].v[0] + float(q6);

    int ut0 = 0; int ut1 = 0; int ut2 = 0;
    float qc5 = (ut0 == 0 ? carr[bump(ut1)] : carr[bump(ut2)])[bump(ut0)];
    r[g * 25 + 24] = qc5 + float(ut0) + float(ut1) * 10.0f + float(ut2) * 100.0f;
}
