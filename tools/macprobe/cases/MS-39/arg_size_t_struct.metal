// MS-39: a struct with a size_t member as an argument //! grid 1; buffer 0 float 8 0; buffer 1 int 8 5 6 7 8
struct S { size_t n; }; kernel void k(device float *o [[buffer(0)]], constant S &s [[buffer(1)]]) { o[0] = s.n; }
