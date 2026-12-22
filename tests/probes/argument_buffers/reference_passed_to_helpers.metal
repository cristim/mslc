// EXPECT: valid
// A nested member of an argument buffer passed to a helper, through two levels, from two buffers of one type. The
// helper is emitted once per set of descriptors and takes the address: k is at 8 in Foo, and b is at 16 in Bar.
// REFLECT: { "name": "b.t", "kind": "Texture", "id": 2, "array_length": 1, "offset": 16, "size": 8,
// REFLECT: { "name": "b.k", "kind": "Data", "id": 3, "array_length": 1, "offset": 24, "size": 4, "type": "float" }
// DISASM-MATCH: OpFunctionParameter %_ptr_PhysicalStorageBuffer__struct_[0-9]+
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 1 Offset 16[^0-9]
#include <metal_stdlib>
using namespace metal;
struct Foo { texture2d<float> t; float k; };
struct Bar { Foo a; Foo b; };
float4 inner(constant Foo &f) { return f.t.read(uint2(0)) * f.k; }
float4 outer(constant Bar &s) { return inner(s.a) + inner(s.b); }
kernel void k(constant Bar &x [[buffer(0)]], constant Bar &y [[buffer(1)]], device float4 *o [[buffer(2)]]) {
    o[0] = outer(x) + outer(y) + inner(y.b);
}
