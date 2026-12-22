// EXPECT: error an atomic on an element of "t", an array of textures, is not lowered
#include <metal_stdlib>
using namespace metal;
kernel void k(array<texture2d<uint, access::read_write>, 2> t) {
    t[1].atomic_fetch_add(uint2(0), 1);
}
