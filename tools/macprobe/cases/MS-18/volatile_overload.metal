// MS-18: overload on volatile //! names a b
[[host_name("a")]] kernel void k(device uint *v [[buffer(0)]]) {} [[host_name("b")]] kernel void k(volatile device uint *v [[buffer(0)]]) {}
