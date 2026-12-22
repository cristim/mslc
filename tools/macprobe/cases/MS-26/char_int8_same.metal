// MS-26: is_same of char, int8_t and signed char //! grid 1; buffer 0 uint 8 0
kernel void k(device uint *o [[buffer(0)]]) { char c = 1; int8_t s = 1; o[0] = is_same_v<char, int8_t> ? 1 : 2; o[1] = is_same_v<char, signed char> ? 1 : 2; o[2] = is_same_v<int8_t, signed char> ? 1 : 2; o[3] = sizeof(true ? c : s); }
