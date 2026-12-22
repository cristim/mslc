// EXPECT: valid
// auto& on a const source deduces const; program constants, a program-scope C array by value, alignas and a
// metal::array member's binding passed whole to a helper are all taken ([dcl.struct.bind]).
// DISASM: OpFunctionCall
#include <metal_stdlib>
using namespace metal;
struct P { uint a; uint b; };
struct Q { array<uint2, 2> v; uint z; };
constant P kP = { 4u, 5u };
constant uint kA[3] = { 1u, 2u, 3u };
uint sum(array<uint2, 2> v) { return v[0].x + v[1].y; }
uint f(const device P *p) { auto& [a, b] = *p; return a + b; }
kernel void structured_binding_const_sources(device uint *o [[buffer(0)]], device P *s [[buffer(1)]])
{
    const P local = { o[0], 2u };
    auto& [la, lb] = local;
    const device auto& r = s[0];
    auto& [ra, rb] = r;
    constant auto& [ca, cb] = kP;
    auto& [da, db] = kP;
    auto [x, y, z] = kA;
    y += o[1];
    alignas(16) auto [aa, ab] = kP;
    aa += 1u;
    Q q = { { { uint2(1u, 2u), uint2(3u, 4u) } }, o[2] };
    thread auto& [v, w] = q;
    o[3] = la + lb + ra + rb + ca + cb + da + db + x + y + z + aa + ab + sum(v) + w + f(s);
}
