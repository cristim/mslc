// EXPECT: valid
//
// An auto reference bound to a packed member or element is a reference to the packed type, in every address space:
// sizeof is 12 and alignof 4 where the value read through it is a float3 of 16. Expressions of the reference and an
// auto copied from it follow, and so does an array length; a const reference to a member of a temporary is the same.
// Every value was read from Apple.
struct P { packed_float3 p; float3 v; };
P make() { P s; s.p = packed_float3(1.0f); s.v = float3(1.0f); return s; }

kernel void auto_reference_packed(device P *dp [[buffer(0)]], constant P *cp [[buffer(1)]],
    uint i [[thread_position_in_grid]], uint l [[thread_index_in_threadgroup]])
{
    P s;
    s.p = packed_float3(1.0f, 2.0f, 3.0f);
    s.v = float3(1.0f);
    threadgroup P tg[4];
    packed_float3 arr[2];
    arr[1] = s.p;
    thread auto &h = s.p;
    device auto &q = dp[i].p;
    threadgroup auto &g = tg[l].p;
    constant auto &k = cp[i].p;
    thread auto &e = arr[1];
    thread auto &u = s.v;
    const thread auto &t = s.p;
    const thread auto &temporary = make().p;
    auto sum = h + h;
    auto scaled = q * 2;
    auto copy = g;
    float b[sizeof(h)];
    static_assert(sizeof(h) == 12 && alignof(h) == 4 && sizeof(q) == 12 && sizeof(g) == 12 && sizeof(k) == 12, "spaces");
    static_assert(sizeof(e) == 12 && sizeof(t) == 12 && sizeof(u) == 16 && sizeof(h.xy) == 8, "element, const, unpacked");
    static_assert(sizeof(h + h) == 12 && sizeof(q + u) == 12 && sizeof(u + q) == 16, "expressions");
    static_assert(sizeof(temporary) == 12 && alignof(temporary) == 4, "a temporary's member");
    static_assert(sizeof(sum) == 12 && sizeof(scaled) == 12 && sizeof(copy) == 12 && sizeof(b) == 48, "autos, length");
    tg[l].p = s.p;
    b[11] = 1.0f;
    dp[i].v = float3(h) + float3(q) + float3(g) + float3(k) + float3(e) + u + float3(t) + float3(sum)
        + float3(scaled) + float3(copy) + float3(temporary) + b[11];
}
