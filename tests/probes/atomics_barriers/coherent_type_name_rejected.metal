// EXPECT: error cannot also use the coherent qualifier
// The type would win over the qualifier where it is in scope, so the two are refused together.
typedef int coherent;
kernel void k(coherent device int *o [[buffer(0)]]) { o[0] = 1; }
