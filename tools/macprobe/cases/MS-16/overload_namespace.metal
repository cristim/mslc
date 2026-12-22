// MS-16: overload in a namespace //! names n::k k2 n::k2
namespace n { kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; } [[host_name("k2")]] kernel void k(device float *o [[buffer(0)]]) { o[0] = 2; } }
