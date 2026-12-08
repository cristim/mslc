// EXPECT: valid
// DISASM: OpEntryPoint GLCompute
namespace n {
[[kernel]] void k(device int* d [[buffer(0)]]) { d[0] = 1; }
}
