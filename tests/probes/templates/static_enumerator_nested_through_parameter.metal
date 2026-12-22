// EXPECT: valid
// Refs #555 (values from clang++ -std=c++17). "T::E::v" and "T::I::f" go through a member enum or a member alias of
// the bound type, above or below the template, and never through a namespace T.
// DISASM: OpConstant %int 171
// DISASM: OpConstant %int 173
// DISASM: OpConstant %int 174
// DISASM-NOT: OpConstant %int 172
#include <metal_stdlib>
using namespace metal;
namespace T { namespace Kind { enum { v = 172 }; } struct I { static int f() { return 172; } }; }
struct J { static int f() { return 173; } };
struct Above { enum Kind { v = 171 }; typedef J I; };
template <typename T> int enumerator() { return T::Kind::v; }
template <typename T> int aliased() { return T::I::f(); }
template <typename T> int scoped() { return int(T::M::b); }
struct Below { enum class M { a = 2, b = 174 }; };
kernel void m(device int* o [[buffer(0)]]) { o[0] = enumerator<Above>() + aliased<Above>() + scoped<Below>(); }
