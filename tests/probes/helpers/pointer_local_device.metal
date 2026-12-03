// EXPECT: valid
// DISASM: OpConvertUToPtr
// DIFFCHECK-RANGE: n 0 3
// A device pointer local: initialised from pointer arithmetic or a
// conditional, stepped with += and ++, indexed, dereferenced and passed on.
#include <metal_stdlib>
using namespace metal;
float sum3(device const float* p) { return p[0] + p[1] + p[2]; }
kernel void pointer_local_device(device const float* in [[buffer(0)]], device float* out [[buffer(1)]],
                                 constant uint* n [[buffer(2)]], uint gid [[thread_position_in_grid]])
{
    device const float* p = in + gid;
    device float* q = out;
    q += 1;
    device const float* r = (n[gid] % 2 == 0) ? p : in + 4;
    r += n[gid];
    ++r;
    q[gid] = *p + p[1] + sum3(r) + sum3(p + 1) + r[-1];
}
