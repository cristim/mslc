// EXPECT: error the value "f" returns cannot hold mem_flags
// Nor a [[color]] member.
#include <metal_stdlib>
using namespace metal;
struct Out { mem_flags c [[color(0)]]; };
fragment Out f() {
  Out o;
  o.c = mem_flags::mem_device;
  return o;
}
