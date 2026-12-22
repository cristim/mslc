// MS-02 request: function constant sizes a local array //! std 3.1
constant int c [[function_constant(0)]]; kernel void k(device float *o [[buffer(0)]], const device float *a [[buffer(1)]]) { float x[c]; x[0]=1; o[0]=x[0]; }
