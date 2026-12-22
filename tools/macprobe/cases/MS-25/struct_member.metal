// MS-25: coherent, struct member //! std 3.2
struct A { coherent device uint *p; }; kernel void k(constant A &s [[buffer(0)]]) { s.p[0] = 1; }
