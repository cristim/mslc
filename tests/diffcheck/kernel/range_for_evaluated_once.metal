// RUN: grid=16 local=8 cases=3
// The range of a range-based for is evaluated once, before the loop and outside the scope of its variable: an index
// with a side effect, an index the body changes, and an index that has the name of the loop variable. And the
// increment of a for names the variable its condition declares, with continue and break in the body. Compared with
// Apple by value; every output is an int.
#include <metal_stdlib>
using namespace metal;
struct Q { int v[3]; };
kernel void k(device int *o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
    const int n = int(g);
    int m[3][3] = { { 1, 2, 3 }, { 4, 5, 6 }, { 7, 8, n } };
    int c = n % 3;
    int r0 = 0;
    for (int e : m[c++]) { r0 = r0 * 10 + e; }
    r0 = r0 * 10 + c;
    int j = n % 2;
    int r1 = 0;
    for (int e : m[j]) { j = 2; r1 = r1 * 10 + e; }
    int i = (n + 1) % 3;
    int r2 = 0;
    for (int i : m[i]) { r2 = r2 * 10 + i; }
    r2 = r2 * 10 + i;
    Q qs[2] = { { { 1, 2, 3 } }, { { 4, 5, n } } };
    int d = 0;
    int r3 = 0;
    for (int e : qs[d++ + n % 2].v) { r3 += e * (d + 1); }
    int r4 = 0;
    for (int s = 1; int x = s < 30 ? 1 + (s * (n + 2)) % 5 : 0; s += x) { if (x == 3) continue; r4 += x * s; }
    int r5 = 0;
    for (int s = 1; int x = s < 40 ? 1 + (s + n) % 7 : 0; s += x) { if (r5 > 50) break; r5 += x; if (x & 1) continue; r5 += 100; }
    // Each loop ends by its condition even if a break failed to leave it, so a wrong lowering shows as a wrong value.
    int r6 = 0;
    for (int s = 1; int x = 10 - s; s += x > 3 ? 1 : x) { if (s == 3 + n % 3) break; r6 = r6 * 2 + x; }
    int t[2][3][2] = { { { 1, 2 }, { 3, 4 }, { 5, 6 } }, { { 7, 8 }, { 9, 10 }, { 11, 12 } } };
    int u = n;
    int r7 = 0;
    for (int e : t[u++ & 1][u++ % 3]) { r7 = r7 * 16 + e; }
    o[g * 8 + 0] = r0;
    o[g * 8 + 1] = r1;
    o[g * 8 + 2] = r2;
    o[g * 8 + 3] = r3;
    o[g * 8 + 4] = r4;
    o[g * 8 + 5] = r5;
    o[g * 8 + 6] = r6;
    o[g * 8 + 7] = r7 * 4 + u - n;
}
