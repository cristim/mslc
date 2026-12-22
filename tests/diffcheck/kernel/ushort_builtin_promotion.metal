// A ushort built-in promotes to int (MSL 3.1) and is otherwise a ushort: signed results below zero, and sizeof,
// overload, auto and template see 16 bits. A simdgroup is 32 lanes on Apple and the device's width on lavapipe,
// so the lane is checked against the same sums done on its value as an int.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=48 local=12 cases=1 elems=1024

static int pick(ushort) { return 1; }
static int pick(uint) { return 2; }
static int pick(int) { return 3; }
template<typename T> static int width(T) { return sizeof(T); }
static void bump(thread ushort& x) { x += 1; }

static int mixed(int v)
{
    return (v - 5) / 2 + ((v - 5) >> 1) * 16 + (-v) * 256 + (v - 1 < 0 ? v - 7 : 1) * 4096;
}

kernel void ushort_builtin_promotion(
    device int* o [[buffer(0)]],
    uint i [[thread_position_in_grid]],
    ushort tl [[thread_index_in_threadgroup]],
    ushort lane [[thread_index_in_simdgroup]],
    ushort ql [[thread_index_in_quadgroup]],
    ushort qg [[quadgroup_index_in_threadgroup]])
{
    device int* r = o + i * 16;
    int a = 100;
    a /= tl - 13;
    auto copy = tl;
    r[0] = tl - 5;
    r[1] = tl - 5 < 0;
    r[2] = (tl - 5) >> 1;
    r[3] = (tl - 5) / 2;
    r[4] = -tl;
    r[5] = int(float(tl - 5));
    r[6] = tl > 3 ? tl - 13 : -1;
    r[7] = a;
    r[8] = (ql - 3) / 2 + (qg - 3) * 16;
    r[9] = (lane - 5) / 2 + ((lane - 5) >> 1) * 16 + (-lane) * 256 + (lane - 1 < 0 ? lane - 7 : 1) * 4096
        == mixed(int(uint(lane)));
    r[10] = pick(tl) + pick(ql) * 10 + pick(lane) * 100;
    r[11] = width(tl) + width(ql) * 10 + int(sizeof(tl)) * 100 + int(sizeof(copy)) * 1000;
    r[12] = copy - 13;
    bump(tl);
    bump(ql);
    r[13] = tl - 13;
    r[14] = ql - 13;
}
