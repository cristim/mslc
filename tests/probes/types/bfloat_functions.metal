// EXPECT: valid
// MSL 6.3 to 6.5: the functions lowered for a bfloat or bfloatN widen, compute in float and round once; the
// relational ones give bool or boolN, and select takes a bool or boolN condition.
// DISASM-MATCH: OpExtInst %v3float %[0-9]+ NMin
// DISASM-MATCH: OpExtInst %v3float %[0-9]+ NClamp
// DISASM-MATCH: OpExtInst %v3float %[0-9]+ Sqrt
// DISASM-MATCH: OpExtInst %float %[0-9]+ Floor
// DISASM-MATCH: OpIsNan %v3bool
// DISASM-MATCH: OpSelect %_struct_[0-9]+
// DISASM-NOT: OpSelect %_arr_
#include <metal_stdlib>
using namespace metal;
kernel void k(device bfloat3* o [[buffer(0)]], device const bfloat3* a [[buffer(1)]], device bfloat* s [[buffer(2)]],
    uint g [[thread_position_in_grid]]) {
    bfloat3 x = a[g];
    bfloat3 y = a[g + 1];
    bfloat z = s[g];
    bfloat3 r = abs(x) + fabs(y) + min(x, y) + max(x, z) + fmin(x, y) + fmax(x, y);
    r += clamp(x, z, 2.0bf) + sign(x) + floor(x) + ceil(x) + trunc(x) + rint(x) + round(x);
    r += saturate(x) + step(z, x) + sqrt(x);
    s[g + 1] = floor(z) + sqrt(z);
    bool3 bad = isnan(x) | isinf(y) | signbit(x) | isunordered(x, y);
    bool3 good = isfinite(x) & isnormal(y) & isordered(x, y);
    r = select(r, y, bad);
    r = select(r, z, any(good));
    s[g + 2] = select(z, x.x, isnan(z));
    o[g] = r;
}
