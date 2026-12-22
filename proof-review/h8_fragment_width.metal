// EXPECT: valid today; spec lists thread_execution_width for kernels only (threads_per_simdgroup is the fragment spelling)
#include <metal_stdlib>
using namespace metal;
fragment float4 f(uint w [[thread_execution_width]]) { return float4(w); }
