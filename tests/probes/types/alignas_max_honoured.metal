// EXPECT: valid
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 268435456
//
// Apple honours alignas up to 2^28 bytes: the struct is that aligned, and a member of it sits at that offset.
struct alignas(268435456) S { float a; };
struct O { char c; S s; };
static_assert(alignof(S) == 268435456, "align");
static_assert(sizeof(S) == 268435456, "size");
static_assert(sizeof(O) == 536870912, "outer size");
kernel void alignas_max_honoured(device float *out [[buffer(0)]], device O *o [[buffer(1)]], uint i [[thread_position_in_grid]])
{
    out[i] = o[0].s.a;
}
