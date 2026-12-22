// EXPECT: valid
// MSL 2.2, 2.2.1, 3.1: bfloat2 to bfloat4 and vec<bfloat, n> in locals, constructors, casts, swizzles, constant and
// run-time component indices, helpers, auto, templates, arrays and a conditional with a scalar condition. A bfloatN
// is an array of n bfloats, so no vector instruction takes it.
// DISASM-MATCH: OpTypeArray %_struct_[0-9]+ %uint_2
// DISASM-MATCH: OpTypeArray %_struct_[0-9]+ %uint_3
// DISASM-MATCH: OpTypeArray %_struct_[0-9]+ %uint_4
// DISASM-MATCH: OpSelect %_arr_
// DISASM-NOT: OpVectorShuffle %_arr_
// DISASM-NOT: OpVectorExtractDynamic
// DISASM-NOT: SPV_KHR_bfloat16
struct S { bfloat3 v; vec<bfloat, 2> w; };
template <typename T> T same(T x) { return x; }
bfloat3 pass(bfloat3 x) { return x; }
float total(float3 x) { return x.x + x.y + x.z; }
kernel void k(device float4* o [[buffer(0)]], device const float4* f [[buffer(1)]], device const int4* n [[buffer(2)]],
    uint g [[thread_position_in_grid]]) {
    bfloat2 a = bfloat2(1.5bf, bfloat(f[g].x));
    bfloat3 b = bfloat3(a, bfloat(2.0f));
    bfloat4 c = bfloat4(f[g]);
    bfloat4 d = bfloat4(n[g]);
    bfloat4 e = bfloat4(a, a);
    bfloat3 s = bfloat3(bfloat(f[g].y));
    bfloat3 t = (bfloat3)c;
    vec<bfloat, 3> u = bfloat3();
    b.xy = a.yx;
    c.wz = 1.5bf;
    s.x = d.w;
    s[1] = a.x;
    s[g] = b[g];
    bfloat picked = c[g & 3] ;
    auto again = pass(same(b));
    bfloat3 list[2] = { again, t };
    list[g & 1] = u;
    S local;
    local.v = list[1];
    local.w = c.xw;
    bfloat3 chosen = g > 1 ? local.v : picked;
    float3 wide = float3(chosen);
    float2 pair = float2(local.w);
    int4 whole = int4(d);
    o[g] = float4(total(float3(list[0])) + pair.x, wide.y, float(e.z) + float(s.zyx.x), float(whole.x));
}
