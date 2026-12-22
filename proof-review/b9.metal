// EXPECT valid: is_same is false for ushort and half, the literal forms are bfloats, 0xbf and 0x1bf stay integers 191 and 447
#include <metal_stdlib>
using namespace metal;
static_assert(is_same<bfloat, bfloat>::value && !is_same<bfloat, ushort>::value && !is_same<bfloat, half>::value, "same");
static_assert(is_floating_point<bfloat>::value && is_signed<bfloat>::value && !is_integral<bfloat>::value, "traits");
static_assert(0xbf == 191 && 0x1bf == 447, "hex");
kernel void k(device bfloat* o [[buffer(0)]]) {
    static_assert(sizeof(1.0bf) == 2 && sizeof(1.0bf + 1) == 2 && sizeof(1.0bf + 1.0f) == 4, "size");
    o[0] = 1.0bf; o[1] = 1.0BF16; o[2] = 0x1.8p1bf; o[3] = 2.5e-3bf16;
}
