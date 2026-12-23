// EXPECT: valid
// MSL 4.1 section 5.1.10: two functions that take each other's names have different names. The builtins tell which
// body each entry point has.
// DISASM-ENTRY-BUILTINS: b GlobalInvocationId
// DISASM-ENTRY-BUILTINS: a LocalInvocationIndex
// REFLECT: "name": "a"
// REFLECT: "name": "b"
#include <metal_stdlib>
using namespace metal;
[[host_name("b")]] kernel void a(device uint* d [[buffer(0)]], uint i [[thread_position_in_grid]]) { d[i] = 1; }
[[host_name("a")]] kernel void b(device uint* d [[buffer(0)]], uint i [[thread_index_in_threadgroup]]) { d[i] = 2; }
