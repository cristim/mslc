// EXPECT: valid
// DISASM-MATCH: OpExtInst %int %[^ ]+ SMax
// DISASM-MATCH: OpExtInst %int %[^ ]+ SAbs
// A struct declared after the template that shares a library function's name does not hide the function there.
#include <metal_stdlib>
using namespace metal;
template <typename T> int g(T t) { return max(t.x, 3); }
template <typename T> int h(T t) { return abs(t.x); }
struct max { int x; };
struct abs { int x; };
struct W { int x; abs inner; };
kernel void k(device int *o [[buffer(0)]], uint i [[thread_position_in_grid]]) {
  struct max m = { int(i) }; W w = { int(i) - 5, { 1 } };
  o[0] = g(m); o[1] = h(w);
}
