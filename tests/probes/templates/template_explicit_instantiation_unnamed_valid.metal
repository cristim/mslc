// EXPECT: valid
// MSL 4.1 section 5.1.11: an explicit instantiation without [[host_name]] has the template's name, as in the
// specification's example, beside instantiations of it that are renamed. The stage may stand in the list.
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "bar"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "bar_float"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "bar_uint"
// DISASM-MATCH: OpEntryPoint GLCompute %[0-9]+ "space::baz"
// REFLECT: "name": "bar"
// REFLECT: "name": "bar_float"
// REFLECT: "name": "bar_uint"
// REFLECT: "name": "space::baz"
#include <metal_stdlib>
using namespace metal;
template <typename T> kernel void bar(device T* x [[buffer(0)]]) { x[0] = T(1); }
template kernel void bar(device int*);
template [[host_name("bar_float")]] kernel void bar(device float*);
template [[host_name("bar_uint"), kernel]] void bar(device uint*);
namespace space {
template <typename T> kernel void baz(device T* x [[buffer(0)]]) { x[0] = T(2); }
}
template [[kernel]] void space::baz<int>(device int*);
