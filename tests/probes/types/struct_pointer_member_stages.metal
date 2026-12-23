// EXPECT: valid
// DISASM: OpEntryPoint Vertex
// DISASM: OpEntryPoint Fragment
// A vertex and a fragment function share a class template that points at itself, beside a member to a struct
// that is only declared.
#include <metal_stdlib>
using namespace metal;
struct Opaque;
template <typename T> struct List { T v; device List<T> *next; };
struct S { device List<float4> *head; device Opaque *o; };
vertex float4 struct_pointer_member_stages_v(constant S &s [[buffer(0)]], uint i [[vertex_id]])
{ return s.head[i].next->v; }
fragment float4 struct_pointer_member_stages_f(constant S &s [[buffer(0)]])
{ return s.head->next->next->v; }
