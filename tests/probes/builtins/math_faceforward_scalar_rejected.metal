// EXPECT: error faceforward takes vectors
// Negative control: Apple reports faceforward of scalars as an ambiguous call.
kernel void math_faceforward_scalar_rejected(device float* o [[buffer(0)]]) {
    o[0] = faceforward(o[1], o[2], o[3]);
}
