// EXPECT: error divide takes float or half
// Apple: "call to 'divide' is ambiguous".
kernel void k(device int* o [[buffer(0)]]) {
    o[0] = divide(1, 2);
}
