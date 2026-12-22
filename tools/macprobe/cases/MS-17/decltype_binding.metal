// MS-17: decltype of a binding //! grid 1; buffer 0 uint 4; buffer 1 uint 32 1 2 3 4 5 6 7 8; buffer 2 uint 2 7 9
struct P { uint a; uint b; }; struct Q { P p; uint2 v; float2x2 m; bool f; uint n[2]; }; struct W { P x[2]; thread P &operator[](uint i) thread { return x[i]; } }; thread P &pick(thread P &p) { return p; }
kernel void k(device uint *o [[buffer(0)]], device Q *d [[buffer(1)]], constant P &c [[buffer(2)]]) { const auto [x, y] = c; o[0] = is_same_v<decltype(x), const uint>; o[1] = is_same_v<decltype(x), uint>; }
