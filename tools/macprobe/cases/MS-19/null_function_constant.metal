// MS-19: argument with an undefined function constant //! grid 1; buffer 0 uint 4
constant bool u [[function_constant(0)]]; constant bool has = is_function_constant_defined(u); kernel void k(device uint *o [[buffer(0)]], constant uint *c [[buffer(1), function_constant(has)]]) { o[0] = has ? 1 : 2; }
