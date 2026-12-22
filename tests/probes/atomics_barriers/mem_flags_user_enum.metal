// EXPECT: valid
// A file-scope enum named mem_flags is the file's own, casts included.
#include <metal_stdlib>
using namespace metal;
enum class mem_flags : uint { mine = 7 };
kernel void k(device uint* o [[buffer(0)]]) {
  mem_flags f = mem_flags::mine;
  o[0] = uint(f);
}
