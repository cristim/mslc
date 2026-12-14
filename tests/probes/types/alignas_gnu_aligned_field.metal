// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16
//
// aligned(16) on a field raises its offset and the struct's alignment; aligned(1) never lowers one.
// Apple: A=16 S=32 for F, A=4 S=8 for G.
struct F { char c; float a __attribute__((aligned(16))); };
struct G { char c; float a __attribute__((aligned(1))); };
static_assert(alignof(F) == 16 && sizeof(F) == 32, "raised");
static_assert(alignof(G) == 4 && sizeof(G) == 8, "not lowered");
kernel void alignas_gnu_aligned_field(device float *out [[buffer(0)]], device F *f [[buffer(1)]], device G *g [[buffer(2)]], uint i [[thread_position_in_grid]])
{
    out[i] = f[0].a + g[0].a;
}
