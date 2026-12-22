// EXPECT: error reads are sampled-image fetches
// Apple has no sample on a coherent texture, and its read is a fetch.
kernel void k(texture2d<float, access::sample, memory_coherence_device> t [[texture(0)]]) {
}
