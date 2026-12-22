// EXPECT: valid
// MSL 2.1, 2.24, 3.1: scalar bfloat in locals, helpers, overloads, struct members, references, threadgroup memory
// and local arrays, with its operators, casts and the implicit conversions it has (to float, from an integer).
// DISASM-MATCH: OpBitwiseXor %ushort %[0-9]+ %ushort_32768
// DISASM-MATCH: OpFDiv %float
// DISASM-MATCH: OpFOrdLessThan %bool
struct S { bfloat a; bfloat b; float c; };
bfloat twice(bfloat x) { return x * 2; }
float pick(bfloat x) { return x; }
float pick(half x) { return x; }
template <typename T> T same(T x) { return x; }
void bump(thread bfloat& x) { x += 1; }
kernel void k(device float* o [[buffer(0)]], device S* s [[buffer(1)]], constant bfloat& r [[buffer(2)]],
    device bfloat* b [[buffer(3)]], device const int* n [[buffer(4)]], threadgroup bfloat* tg [[threadgroup(0)]],
    uint g [[thread_position_in_grid]]) {
    bfloat x = r;
    bfloat y = n[g];
    bfloat list[2] = { x, y };
    bfloat z = {};
    bump(z);
    x += y; x -= 1; x *= y; x /= 3; x++; --x;
    float f = 1.0f;
    f += x;
    z = x < y ? -x : twice(list[g & 1]);
    bfloat w = x == 1 ? y : z;
    float m = y > f ? x : f;
    device bfloat& ref = b[g];
    ref = same(w) + s[g].a / s[g].b;
    tg[g] = bfloat(half(x)) + bfloat(uint(y)) + bfloat(!x);
    b[g + 1] = tg[g];
    S local = s[g];
    s[g + 1] = local;
    s[g].b = static_cast<bfloat>(s[g].c);
    if (w) { f += m; }
    o[g] = f + pick(w) + float(int(w)) + float2(w, w).x + sizeof(bfloat);
}
