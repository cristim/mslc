// Unsigned 32-bit offsets in pointer difference p - q widen to signed 64-bit long before subtracting,
// and conditional const pointee qualification preserves const overload selection.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

int pick(thread int& x) { x = 99; return 1; }
int pick(const thread int& x) { return 2; }

kernel void pointer_local_thread_diff_unsigned(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint l [[thread_position_in_grid]])
{
    int a[8] = { 0, 1, 2, 3, 4, 5, 6, 7 };
    uint u = uint(in[l]) % 2u;
    thread int* p = a + 3;
    const thread int* cp = a + 1;
    long d = (a + u) - p;
    long d2 = &a[u] - (p + 1u);
    long d3 = (cp + u) - p;
    auto q = in[l] > 0 ? p : cp;
    auto q2 = in[l] > 0 ? cp : p;
    int picked = pick(*q) + pick(*q2) + *(in[l] > 0 ? p : cp);
    out[l] = (d < 0 ? 100 : 0) + int(d >> 32) * 10 + int(d) + int(d2) + int(d3) + picked + a[1];
}
