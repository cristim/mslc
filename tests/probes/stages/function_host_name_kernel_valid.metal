// EXPECT: valid
// MSL 4.1 section 5.1.10: [[host_name("x")]] on a function renames what the Metal Framework API sees. In a list, in
// its own list, from a macro, as concatenated literals, in a namespace, and sharing its name with a helper.
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "abc"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "xyz"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "from_macro_joined"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "outside"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "twice"
// DISASM-NO-MATCH: OpEntryPoint GLCompute %[0-9]+ "func
// REFLECT: "name": "abc"
// REFLECT: "name": "xyz"
// REFLECT: "name": "from_macro_joined"
// REFLECT: "name": "outside"
// REFLECT: "name": "twice"
// REFLECT-NOT: "name": "func
#include <metal_stdlib>
using namespace metal;
#define HOST_NAME "from_macro"

int twice(int x) { return x * 2; }

[[host_name("abc")]] [[kernel]] void funcA(device int* d [[buffer(0)]]) { d[0] = 1; }
[[kernel, host_name("xyz")]] void funcX(device int* d [[buffer(0)]]) { d[0] = 2; }
[[host_name(HOST_NAME "_joined")]]
kernel void funcM(device int* d [[buffer(0)]]) { d[0] = 3; }
namespace space {
[[host_name("outside")]] kernel void funcN(device int* d [[buffer(0)]]) { d[0] = 4; }
}
[[host_name("twice")]] kernel void funcT(device int* d [[buffer(0)]]) { d[0] = twice(d[0]); }
