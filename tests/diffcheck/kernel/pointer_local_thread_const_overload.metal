// Overload resolution, const-from-mutable conversion, and enum deref through const/enum thread pointers.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=256

enum Mode { MA = 10, MB = 20 };
enum class Scoped : int { A = 3, B = 7 };

int pick(thread float& x) { x = 9.0f; return 1; }
int pick(const thread float& x) { return 2; }

kernel void pointer_local_thread_const_overload(
    device const float* in [[buffer(0)]],
    device float* out [[buffer(1)]],
    uint idx [[thread_position_in_grid]])
{
    float a[2] = { in[idx], in[idx + 1] };
    const thread float* cp = a;
    float r = float(pick(*cp)) + a[0];

    thread float* p = a + 1;
    const thread float* cp2 = p;
    r += float(pick(*cp2)) + a[1];

    Mode m[2] = { MA, MB };
    thread Mode* mp = m;
    Mode mx = *mp;
    Scoped s[2] = { Scoped::A, Scoped::B };
    thread Scoped* sp = s;
    int sw = 0;
    switch (*sp) {
        case Scoped::A: sw = 30; break;
        case Scoped::B: sw = 40; break;
    }
    out[idx] = r + float(int(mx) + sw);
}
