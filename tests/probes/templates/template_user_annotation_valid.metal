// EXPECT: valid
// MSL 4.1 section 5.1.12: instantiations inherit the template's annotation unless one overrides it. The template
// names its stage in the list or as a keyword, and a prototype's annotation is the definition's.
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "funcImplInt"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "funcImplFloat"
// REFLECT-COUNT: 1 "user_annotation": "Tcase"
// REFLECT-COUNT: 1 "user_annotation": "FPoverride"
// REFLECT-COUNT: 1 "user_annotation": "keyword"
// REFLECT-COUNT: 1 "user_annotation": "from prototype"
// REFLECT-COUNT: 1 "user_annotation": "own"
// REFLECT-COUNT: 5 "user_annotation"
#include <metal_stdlib>
using namespace metal;
template <typename T> [[user_annotation("Tcase"), kernel]] void funcImpl(device T* x [[buffer(0)]]) { x[0] = T(1); }
template [[host_name("funcImplInt"), kernel]] void funcImpl(device int* x);
template [[host_name("funcImplFloat"), user_annotation("FPoverride"), kernel]] void funcImpl(device float* x);

template <typename T> [[user_annotation("keyword")]] kernel void k(device T* x [[buffer(0)]]) { x[0] = T(2); }
template [[host_name("k_int")]] kernel void k(device int*);

template <typename T> [[user_annotation("from prototype"), kernel]] void p(device T* x [[buffer(0)]]);
template <typename T> kernel void p(device T* x [[buffer(0)]]) { x[0] = T(3); }
template [[host_name("p_int")]] kernel void p(device int*);

template <typename T> [[kernel, max_total_threads_per_threadgroup(8)]] void q(device T* x [[buffer(0)]]) { x[0] = T(4); }
template [[host_name("q_int"), user_annotation("own")]] kernel void q(device int*);
template [[host_name("q_uint")]] kernel void q(device uint*);
