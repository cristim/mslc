// MS-26: is int8_t char or signed char, and are the two one type //! grid 1; buffer 0 uint 8 0
uint f(char) { return 1; } uint f(int8_t) { return 2; }
kernel void k(device uint *o [[buffer(0)]]) { char c = 1; int8_t s = 1; o[0] = f(c); o[1] = f(s); o[2] = sizeof(true ? c : s); }
