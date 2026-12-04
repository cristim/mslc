// EXPECT: valid
// Dereferencing unscoped and scoped enum thread pointers preserves enum type.
enum Mode { MA = 10, MB = 20 };
enum class Scoped : int { A = 1, B = 2 };
kernel void pointer_local_thread_enum(device int* out [[buffer(0)]], uint i [[thread_position_in_grid]])
{
    Mode m[2] = { MA, MB };
    thread Mode* mp = m;
    Mode x = *mp;
    Mode y = *(mp + 1);
    Scoped s[2] = { Scoped::A, Scoped::B };
    thread Scoped* sp = s;
    int r = int(x) + int(y);
    switch (*sp) {
        case Scoped::A: r += 100; break;
        case Scoped::B: r += 200; break;
    }
    switch (*(sp + 1)) {
        case Scoped::A: r += 1; break;
        case Scoped::B: r += 2; break;
    }
    out[i] = r;
}
