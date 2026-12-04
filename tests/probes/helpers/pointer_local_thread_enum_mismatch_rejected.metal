// EXPECT: error holds Mode
// A thread int* cannot be initialized from an array of enum Mode.
enum Mode { MA = 1, MB = 2 };
kernel void pointer_local_thread_enum_mismatch_rejected(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    Mode m[2] = { MA, MB };
    thread int* ip = m;
    out[i] = ip[0];
}
