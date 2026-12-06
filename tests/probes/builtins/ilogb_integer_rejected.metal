// EXPECT: error ilogb takes float or half
// Apple: "call to 'ilogb' is ambiguous".
kernel void k(device int* o [[buffer(0)]]) {
    o[0] = ilogb(3);
}
