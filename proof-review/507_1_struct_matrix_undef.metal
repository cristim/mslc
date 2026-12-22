// EXPECT: valid; a zero or OpUndef return of struct, matrix, bool, enum and half types; no OpUnreachable, no OpKill
#include <metal_stdlib>
using namespace metal;
struct I { float4 p [[position]]; float2 uv; };
struct R { float a; int b[2]; bool c; };
enum E { A, B };
static R mk(float x) { if (x > 1) { R r; r.a = x; r.b[0] = 1; r.b[1] = 2; r.c = true; return r; } discard_fragment(); }
static float3x3 mm(float x) { if (x > 1) return float3x3(1); discard_fragment(); }
static bool bb(float x) { if (x > 2) return true; discard_fragment(); }
static E ee(float x) { if (x > 3) return B; discard_fragment(); }
static half3 hh(float x) { if (x > 4) return half3(1); discard_fragment(); }
fragment float4 fs(I i [[stage_in]]) { R r = mk(i.p.x); return float4(r.a, mm(i.p.y)[0][0], bb(i.p.x) ? 1 : 0, float(hh(i.p.y).x) + (ee(i.p.x) == B ? 1 : 0)); }
