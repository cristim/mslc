// *p++ = *p reads before the store's step, and (s++)->a steps the pointer once however often the access is walked.
// RUN: grid=16 local=8 seed=1 cases=3 elems=256
#include <metal_stdlib>
using namespace metal;
struct S { int a; int b; };
kernel void ord(device int* io [[buffer(0)]], device S* ss [[buffer(1)]], device int* out [[buffer(2)]], uint i [[thread_position_in_grid]]) {
    device int* p = io + i * 4;
    *p++ = *p + 100;
    device S* s = ss + i * 4;
    int r = (s++)->a;
    int r2 = (s++)[0].b;
    (s++)->a = r + r2;
    // The right operand is sequenced before the left for = and the compound operators.
    device int* p2 = io + 128 + i * 8;
    *(p2++ + 1) = *p2 + 100;
    device int* q2 = io + 128 + i * 8 + 3;
    q2[0] = *q2++ + 7;
    device int* rp = io + 128 + i * 8 + 5;
    *rp++ += *rp;
    out[i] = r * 3 + r2 + *p + *p2 * 11 + *q2 * 13 + *rp * 17;
}
