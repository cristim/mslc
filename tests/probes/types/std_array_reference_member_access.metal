// EXPECT: valid
// Member access through a buffer array<T, N> reference: nested structs, vector components, array members, 2D arrays.
// DISASM-MATCH: OpAccessChain %_ptr_PhysicalStorageBuffer_uint %[0-9]+ %int_1[_0-9]* %uint_1[_0-9]*
// DISASM-MATCH: OpAccessChain %_ptr_PhysicalStorageBuffer_uint %[0-9]+ %int_0[_0-9]* %uint_2[_0-9]* %uint_0[_0-9]*
// DISASM-MATCH: OpAccessChain %_ptr_PhysicalStorageBuffer_v3float %[0-9]+ %int_0[_0-9]* %uint_3[_0-9]*
// DISASM-MATCH: OpAccessChain %_ptr_PhysicalStorageBuffer_uint %[0-9]+ %int_0[_0-9]* %uint_4[_0-9]* %int_1[_0-9]*
// DISASM-MATCH: OpAccessChain %_ptr_PhysicalStorageBuffer_uint %[0-9]+ %int_1[_0-9]* %int_0[_0-9]* %uint_1[_0-9]*
#include <metal_stdlib>
using namespace metal;
struct Inner { uint a; uint b; };
struct E { float x; uint n; Inner inner; float3 v; uint arr[3]; };
struct S { array<E, 2> e; array<array<E, 2>, 2> g; };
static void writeMembers(device array<E, 2> &e, uint i, uint j) {
    e[1].n = 3u;
    e[i].inner.b = e[i].inner.a + 1u;
    e[i].v.y = 4.0f;
    e[i].arr[j] = e[i].n + j;
}
static uint readConstMembers(constant array<E, 2> &e, uint i, uint j) {
    return e[i].n + e[i].inner.b + uint(e[i].v.y) + e[i].arr[j];
}
static void writeGrid(device array<array<E, 2>, 2> &g, uint i) {
    g[1][0].n = g[0][i].inner.a;
}
kernel void std_array_reference_member_access(
    device S *s [[buffer(0)]],
    constant S &c [[buffer(1)]],
    device uint *o [[buffer(2)]],
    uint i [[thread_position_in_grid]]) {
    device array<E, 2> &localRef = s->e;
    localRef[0].n = 7u;
    localRef[0].inner.a = localRef[0].n;
    localRef[0].v.z = 2.0f;
    localRef[0].arr[1] = 9u;
    writeMembers(localRef, i & 1u, i % 3u);
    constant array<E, 2> &cRef = c.e;
    writeGrid(s->g, i & 1u);
    o[0] = readConstMembers(cRef, i & 1u, i % 3u) + localRef[0].arr[1];
}
