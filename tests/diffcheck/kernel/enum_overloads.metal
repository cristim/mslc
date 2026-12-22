// RUN: grid=16 local=8 cases=3
// Which overload an enumeration argument chooses ([conv.prom], [over.ics.rank]), as values: every overload
// returns its own constant.
#include <metal_stdlib>
using namespace metal;
enum class E : uint { A = 1 };
enum class F : uint { A = 1 };
enum class G { A = 1 };
enum C : uchar { c1 = 1 };
enum S : ushort { s1 = 1 };
enum U : uint { u1 = 1 };
int f(E x) { return 11; }
int f(F x) { return 12; }
int f(uint x) { return 13; }
int fromReference(const thread E& x) { return 14; }
int fromReference(uint x) { return 15; }
int own(uchar x) { return 21; }
int own(ushort x) { return 22; }
int own(int x) { return 23; }
int wide(int x) { return 31; }
int wide(uint x) { return 32; }
int wide(float x) { return 33; }
int scoped(int x) { return 41; }
template <typename T> int scoped(T x) { return 42; }
template <typename T> T same(T x) { return x; }
template <typename T> int of(T x, E e) { return int(x) + int(e); }
struct Table {
    int v;
    int operator[](E e) const { return 51; }
    int operator[](uint i) const { return 52; }
};
kernel void k(device int *o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
    E e = E::A;
    C c = c1;
    S s = s1;
    U u = u1;
    Table t = { int(g) };
    o[g * 8 + 0] = f(e) * 10000 + f(F::A) * 100 + f(uint(g));
    o[g * 8 + 1] = fromReference(e) * 100 + f(same(e));
    o[g * 8 + 2] = own(c) * 10000 + own(s) * 100 + own(c + 1);
    o[g * 8 + 3] = wide(c) * 10000 + wide(s) * 100 + wide(u);
    o[g * 8 + 4] = scoped(G::A) * 100 + scoped(int(g));
    o[g * 8 + 5] = of(int(g), e);
    o[g * 8 + 6] = t[e] * 100 + t[g];
    o[g * 8 + 7] = int(sizeof(same(c))) * 100 + int(sizeof(same(e)));
}
