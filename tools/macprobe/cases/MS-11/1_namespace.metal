// MS-11 request: name of a kernel in a namespace //! names a ns::a
namespace ns { kernel void a(device uint *o [[buffer(0)]]) { o[0] = 1; } }
