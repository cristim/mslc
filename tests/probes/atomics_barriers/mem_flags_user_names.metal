// EXPECT: valid
// A source may use the name mem_flags for its own enum, variable, parameter and member.
#include <metal_stdlib>
using namespace metal;
namespace u { enum class mem_flags : uint { mine = 7 }; uint g() { return uint(mem_flags::mine); } }
struct S { uint mem_flags; uint twice() { return mem_flags * 2; } };
uint h(uint mem_flags) { return mem_flags + 1; }
kernel void k(device uint* o [[buffer(0)]]) {
  uint mem_flags = 3;
  S s;
  s.mem_flags = mem_flags;
  o[0] = u::g() + s.twice() + h(mem_flags);
}
