// EXPECT: valid
// C++17 [dcl.fct]/5: "constant float4 v[]" is a pointer to float4, so v[i] is element i and not component i of the
// first element (cristim/mslc#545).
// DISASM-NOT: OpVectorExtractDynamic
// DISASM-MATCH: OpPtrAccessChain|OpAccessChain %_ptr_PhysicalStorageBuffer_v4float
// REFLECT: "kind": "Buffer", "metal_index": 1,
#include <metal_stdlib>
using namespace metal;
vertex float4 k(constant float4 v[] [[buffer(1)]], uint i [[vertex_id]]) { return v[i]; }
