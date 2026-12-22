// MS-25: coherent, field by value //! std 3.2
struct A { coherent uint x; }; kernel void k(device A *a [[buffer(0)]]) { a->x = 1; }
