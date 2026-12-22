// EXPECT valid vertex and fragment functions, a class template, a pointer to a struct that is only declared
#include <metal_stdlib>
using namespace metal;
struct Opaque;
template <typename T> struct List { T v; device List<T> *next; };
struct S { device List<float4> *head; device Opaque *o; };
vertex float4 s11v(constant S &s [[buffer(0)]], uint i [[vertex_id]]) { return s.head[i].next->v; }
fragment float4 s11f(constant S &s [[buffer(0)]]) { return s.head->next->next->v; }
