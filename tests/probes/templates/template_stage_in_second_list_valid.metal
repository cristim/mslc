// EXPECT: valid
// MSL 4.1 section 5.1: the stage is in the second attribute list of the template.
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "k"
#include <metal_stdlib>
using namespace metal;
template <typename T> [[maybe_unused]] [[kernel]] void k(device T* x [[buffer(0)]]) { x[0] = T(1); }
template [[kernel]] void k(device int*);
