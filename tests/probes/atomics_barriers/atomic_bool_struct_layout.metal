// EXPECT: valid
// Measured on Apple's compiler (Metal 4.0): atomic_bool has sizeof and alignof 4, and
// struct { char c; atomic_bool b; char d; } has size 12. Arrays and nesting follow from that.
// DISASM-CAPTURE: OpDecorate %_runtimearr_(_struct_[0-9]+) ArrayStride 12
// DISASM-CAPTURE: OpDecorate %_runtimearr_(_struct_[0-9]+) ArrayStride 20
// DISASM-CAPTURE: OpDecorate %_runtimearr_(_struct_[0-9]+) ArrayStride 32
// DISASM-MATCH-CAPTURED: OpMemberDecorate %$1 1 Offset 4
// DISASM-MATCH-CAPTURED: OpMemberDecorate %$1 2 Offset 8
// DISASM-MATCH-CAPTURED: OpMemberDecorate %$2 1 Offset 4
// DISASM-MATCH-CAPTURED: OpMemberDecorate %$2 2 Offset 16
// DISASM-MATCH-CAPTURED: OpMemberDecorate %$3 1 Offset 4
// DISASM-MATCH-CAPTURED: OpMemberDecorate %$3 2 Offset 16
// DISASM-MATCH: OpDecorate %_arr_uint_uint_3[_0-9]* ArrayStride 4
#include <metal_stdlib>
using namespace metal;
struct S { char c; atomic_bool b; char d; };
struct A { char c; atomic_bool flags[3]; char d; };
struct O { char a; S inner; char z[13]; };
static_assert(sizeof(atomic_bool) == 4, "size");
static_assert(alignof(atomic_bool) == 4, "alignment");
static_assert(sizeof(atomic<bool>[3]) == 12, "array");
static_assert(sizeof(S) == 12, "S");
static_assert(sizeof(A) == 20, "A");
static_assert(sizeof(O) == 32, "O");
kernel void atomic_bool_struct_layout(device S* s [[buffer(0)]], device A* a [[buffer(1)]], device O* o [[buffer(2)]],
    uint g [[thread_position_in_grid]])
{
    atomic_store_explicit(&s[g].b, true, memory_order_relaxed);
    atomic_store_explicit(&a[g].flags[g % 3u], true, memory_order_relaxed);
    atomic_store_explicit(&o[g].inner.b, true, memory_order_relaxed);
}
