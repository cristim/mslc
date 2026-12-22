// MS-17: the binding names the function of its initialiser
struct P { uint a; uint b; }; struct Q { P p; uint2 v; float2x2 m; bool f; uint n[2]; }; struct W { P x[2]; thread P &operator[](uint i) thread { return x[i]; } }; thread P &pick(thread P &p) { return p; }
kernel void k(device uint *o [[buffer(0)]], device Q *d [[buffer(1)]], constant P &c [[buffer(2)]]) { auto [pick, b] = pick(d[0].p); o[0] = b; }
