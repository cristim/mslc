// RUN: elems=1024
// MSL 8.6: a NaN converts to 0. The edge profile feeds NaN. An infinity or a value outside the integer's
// range is not defined, so it is replaced by 1 before the conversion; a NaN goes through.
// Measured on Apple's GPU, the same in safe and fast math: a NaN read from a buffer and a scalar literal NAN
// convert to 0, but a literal NAN as a lane of int4(float4(a, b, NAN, c)) gave the thread's index, an undefined
// value. So the kernel has no NAN lane (known-issues.md).
#include <metal_stdlib>
using namespace metal;
// in range: above lo and below hi, exclusive, as the conversion truncates toward zero
#define KEEP(x, lo, hi) (isnan(x) || ((x) > (lo) && (x) < (hi)) ? (x) : 1.0f)
kernel void k(device const float* in [[buffer(0)]], device long* out [[buffer(1)]], device int4* wide [[buffer(2)]],
    uint i [[thread_position_in_grid]])
{
    float x = in[i];
    half h = half(x);
    device long* o = out + i * 12;
    o[0] = char(KEEP(x, -129.0f, 128.0f));
    o[1] = uchar(KEEP(x, -1.0f, 256.0f));
    o[2] = short(KEEP(x, -32769.0f, 32768.0f));
    o[3] = ushort(KEEP(x, -1.0f, 65536.0f));
    o[4] = int(KEEP(x, -2147483000.0f, 2147483000.0f));
    o[5] = uint(KEEP(x, -1.0f, 4294967000.0f));
    o[6] = long(KEEP(x, -9.0e18f, 9.0e18f));
    o[7] = long(ulong(KEEP(x, -1.0f, 1.8e19f)));
    int implicit = KEEP(x, -2147483000.0f, 2147483000.0f);
    o[8] = implicit;
    o[9] = short(isnan(h) || (h > -32000.0h && h < 32000.0h) ? h : 1.0h);
    o[10] = uint(isnan(h) || (h > -1.0h && h < 65000.0h) ? h : 1.0h);
    o[11] = int(isinf(h) ? 1.0h : h);
    wide[i] = int4(float4(o[4] == 0 ? x : 2.5f, KEEP(x, -100.0f, 100.0f), 6.5f, -3.5f));
}
