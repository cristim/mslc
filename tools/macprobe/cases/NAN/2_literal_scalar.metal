// NAN: conversions of a literal NAN //! modes safe fast; grid 64; buffer 0 int 64; buffer 1 uint 64; buffer 2 short 64; buffer 3 long 64
kernel void k(device int *i [[buffer(0)]], device uint *u [[buffer(1)]], device short *s [[buffer(2)]], device long *l [[buffer(3)]], uint g [[thread_position_in_grid]]) { i[g] = int(NAN); u[g] = uint(NAN); s[g] = short(NAN); l[g] = long(NAN); }
