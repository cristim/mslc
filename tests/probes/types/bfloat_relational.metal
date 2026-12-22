// EXPECT: valid
// MSL 6.5 includes bfloat: the relational functions take a bfloat or bfloatN, widened exactly, and give bool or
// boolN; select takes a bool or boolN condition. The least normal bfloat is 2^-126, as for float.
// DISASM-MATCH: OpIsNan %v3bool
// DISASM-MATCH: OpIsInf %v3bool
// DISASM-MATCH: OpFOrdGreaterThanEqual %v3bool
// DISASM-MATCH: OpBitwiseAnd %v3uint
// DISASM-MATCH: OpConstant %float 1\.17549435e-38
// A vector condition chooses lane by lane, a bool the whole array, which OpSelect takes since SPIR-V 1.4.
// DISASM-MATCH: OpSelect %_struct_[0-9]+
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpAny %bool
// DISASM-MATCH-CAPTURED: OpSelect %_arr_[0-9A-Za-z_]+ $1
#include <metal_stdlib>
using namespace metal;
kernel void k(device bfloat3* o [[buffer(0)]], device const bfloat3* a [[buffer(1)]], device bfloat* s [[buffer(2)]],
    uint g [[thread_position_in_grid]]) {
    bfloat3 x = a[g];
    bfloat3 y = a[g + 1];
    bfloat z = s[g];
    bool3 bad = isnan(x) | isinf(y) | signbit(x) | isunordered(x, y);
    bool3 good = isfinite(x) & isnormal(y) & isordered(x, y);
    bool scalar = isnan(z) || isinf(z) || !isfinite(z) || isnormal(z) || signbit(z) || isordered(z, z)
        || isunordered(z, z);
    bfloat3 r = select(x, y, bad);
    r = select(r, z, any(good));
    s[g + 2] = select(z, x.x, scalar);
    o[g] = r;
}
