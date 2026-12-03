// EXPECT: valid
// A signed field sign-extends and an unsigned one zero-extends; the offset and width are scalar uints.
// DISASM: OpBitFieldSExtract %int
// DISASM: OpBitFieldUExtract %v2uint
// DISASM: OpBitFieldInsert %v2uint
kernel void math_extract_insert_bits(
    device const int* s [[buffer(0)]],
    device const uint2* u [[buffer(1)]],
    device const short* h [[buffer(2)]],
    device const long* l [[buffer(3)]],
    device int* sout [[buffer(4)]],
    device uint2* uout [[buffer(5)]],
    device short* hout [[buffer(6)]],
    device long* lout [[buffer(7)]],
    uint i [[thread_position_in_grid]])
{
    sout[i] = extract_bits(s[i], 3, 5);
    uout[i] = extract_bits(u[i], 4u, 7u) + insert_bits(u[i], u[i + 1], 2u, 9u);
    hout[i] = extract_bits(h[i], 1u, 6u) + insert_bits(h[i], h[i + 1], 3, 4);
    lout[i] = extract_bits(l[i], 5u, 40u) + insert_bits(l[i], l[i + 1], 8u, 64u - 8u);
}
