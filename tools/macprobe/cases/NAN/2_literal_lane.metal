// NAN: literal NAN as the third lane //! modes safe fast; grid 64; buffer 0 int 256; buffer 1 float 64 1.5; buffer 2 float 64 2.5
kernel void k(device int4 *o [[buffer(0)]], const device float *a [[buffer(1)]], const device float *b [[buffer(2)]], uint g [[thread_position_in_grid]]) { o[g] = int4(float4(a[g], b[g], NAN, -3.5f)); }
