// EXPECT: valid
// Coherent textures of an array in an argument buffer.
struct A { array<texture2d<float, access::read_write, memory_coherence_device>, 2> t [[id(0)]]; }; kernel void k(constant A &a [[buffer(0)]], uint i [[thread_position_in_grid]]) { a.t[1].write(a.t[0].read(uint2(i, 0)), uint2(0)); }
// DISASM: MakeTexelVisible|NonPrivateTexel
// DISASM: MakeTexelAvailable|NonPrivateTexel
