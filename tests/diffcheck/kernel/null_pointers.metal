// Device and constant pointers as conditions, compared with nullptr and holding it (C++17 [conv.bool],
// [conv.ptr]). Every pointer here is a bound buffer or a null pointer value.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=8 seed=1 cases=3 elems=4096

inline uint read_or(const device uint *p, uint at, uint other) {
    return p ? p[at] : other;
}

kernel void null_pointers(
    device const uint* a [[buffer(0)]],
    device uint* out [[buffer(1)]],
    constant uint* c [[buffer(2)]],
    uint i [[thread_position_in_grid]])
{
    const device uint* p = nullptr;
    const device uint* q = (i & 1u) ? a : nullptr;
    if (i & 2u) {
        p = a + 1;
    }
    uint sum = read_or(p, i, 11u) + read_or(q, i, 13u) * 3u + read_or(nullptr, i, 17u) * 5u;
    sum += (p != nullptr ? 1u : 0u) + (nullptr == q ? 2u : 0u) + (!p ? 4u : 0u);
    sum += (p && q ? 8u : 0u) + (p || q ? 16u : 0u) + (c ? c[0] : 19u);
    bool bound = a;
    sum += uint(bound) * 32u + uint(bool(q)) * 64u;
    while (q) {
        sum += q[i];
        q = nullptr;
    }
    uint local[2] = { 1u, 2u };
    thread uint* t = local;
    if (t++) {
        sum += *t * 128u;
    }
    out[i] = sum;
}
