// MS-18: v[] and *v //! names a b
[[host_name("a")]] kernel void k(constant float *v [[buffer(0)]]) {} [[host_name("b")]] kernel void k(constant float v[] [[buffer(0)]]) {}
