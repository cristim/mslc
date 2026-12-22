// MS-18: overload on the address space of d[] //! names a b
[[host_name("a")]] kernel void k(constant float v[] [[buffer(0)]]) {} [[host_name("b")]] kernel void k(device float v[] [[buffer(0)]]) {}
