// EXPECT: valid
// MSL 4.1 section 5.1.3: the attribute argument names a template parameter, which only an instantiation binds.
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "b"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "sized"
#include <metal_stdlib>
using namespace metal;
template <typename T, uint N> [[kernel, max_total_threads_per_threadgroup(N)]] void k(device T* x [[buffer(0)]]) { x[0] = T(1); }
template <typename T, uint N> [[kernel]] [[max_total_threads_per_threadgroup((N) * 2)]] void s(device T* x [[buffer(0)]]) { x[0] = T(1); }
template [[host_name("sized")]] kernel void s<int, 4>(device int*);
kernel void b(device int* d [[buffer(0)]]) { d[0] = 1; }
