// EXPECT: valid
// DISASM: OpSpecConstant
// DISASM-NO-MATCH: OpFunctionParameter %_ptr_Workgroup
//
// MSL 4.4: a [[threadgroup(n)]] argument is passed to a helper that takes a threadgroup pointer, whole, from an
// element or a step, beside a local array and a second argument, and on to a nested helper.
#include <metal_stdlib>
using namespace metal;
void put(threadgroup float* q, uint i, float v) { q[i] = v; }
float get(const threadgroup float* q, uint i) { return q[i]; }
float outer(threadgroup float* q, uint i) { put(q, i, 1.0f); return get(q, i); }
void bump(threadgroup atomic_uint* a) { atomic_fetch_add_explicit(a, 1u, memory_order_relaxed); }
kernel void helper_threadgroup_kernel_argument(device float* out [[buffer(0)]],
    threadgroup float* t [[threadgroup(0)]], threadgroup float* u [[threadgroup(1)]],
    threadgroup atomic_uint* n [[threadgroup(2)]], uint l [[thread_index_in_threadgroup]])
{
    threadgroup float v[8];
    put(t, l, 2.0f);
    put(&v[0], l, 3.0f);
    put(&t[4], l, 4.0f);
    put(u + 2, l, 5.0f);
    bump(n);
    bump(&n[1]);
    threadgroup float* p = t + 1;
    out[l] = outer(u, l) + get(t, l) + get(v, l) + get(p, l);
}
