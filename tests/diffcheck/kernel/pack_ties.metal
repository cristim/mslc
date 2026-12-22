// RUN: grid=48 local=16 cases=1
// The pack functions on values at (k + 0.5) / max and one unit in the last place either side, where Apple rounds the
// exact product f * max and a float product rounds twice. The values are literals, so both sides start alike.
#include <metal_stdlib>
using namespace metal;
constant float t8[16] = {0.00196078443f, 0.0647058859f, 0.127450988f, 0.190196082f, 0.252941191f, 0.315686285f, 0.37843138f, 0.441176474f, 0.507843137f, 0.570588231f, 0.633333325f, 0.69607842f, 0.758823514f, 0.821568608f, 0.884313703f, 0.947058797f};
constant float s8[16] = {0.0118110236f, 0.051181104f, 0.177165359f, 0.240157485f, 0.303149611f, 0.350393713f, 0.413385838f, 0.476377964f, 0.547244072f, 0.586614192f, 0.641732275f, 0.712598443f, 0.767716527f, 0.822834671f, 0.877952754f, 0.948818922f};
constant float t10[16] = {0.00146627566f, 0.0767350942f, 0.139296189f, 0.199902251f, 0.263440847f, 0.32404691f, 0.386608005f, 0.447214067f, 0.509775162f, 0.568426192f, 0.630987287f, 0.691593349f, 0.754154444f, 0.814760506f, 0.877321601f, 0.937927663f};
constant float t2[16] = {0.166666672f, 0.833333313f, 0.5f, 0.166666672f, 0.833333313f, 0.5f, 0.166666672f, 0.833333313f, 0.5f, 0.166666672f, 0.833333313f, 0.5f, 0.166666672f, 0.833333313f, 0.5f, 0.166666672f};
constant float t5[16] = {0.0483870953f, 0.112903222f, 0.17741935f, 0.274193555f, 0.338709682f, 0.467741936f, 0.532258093f, 0.59677422f, 0.629032254f, 0.661290348f, 0.725806475f, 0.758064508f, 0.822580636f, 0.854838729f, 0.919354856f, 0.95161289f};
constant float t6[16] = {0.00793650839f, 0.0714285746f, 0.134920642f, 0.198412701f, 0.261904776f, 0.325396836f, 0.388888896f, 0.452380955f, 0.53174603f, 0.59523809f, 0.658730149f, 0.722222209f, 0.785714269f, 0.849206328f, 0.912698388f, 0.976190448f};
constant float t16[16] = {2.28885328e-05f, 0.066170752f, 0.128427565f, 0.190699622f, 0.252941191f, 0.315213233f, 0.377470046f, 0.439726859f, 0.501968443f, 0.564209938f, 0.626466751f, 0.688723564f, 0.750980377f, 0.81323719f, 0.875494003f, 0.937750816f};
constant float s16[16] = {4.57777642e-05f, 0.0771965683f, 0.138721883f, 0.200247198f, 0.261772513f, 0.323297828f, 0.384823143f, 0.446348459f, 0.507812738f, 0.569368601f, 0.630863369f, 0.692419231f, 0.753913999f, 0.815469861f, 0.876964629f, 0.938520491f};
static float beside(float x, uint i) { return as_type<float>(as_type<uint>(x) + i % 3u - 1u); }
kernel void k(device uint4 *a [[buffer(0)]], device uint4 *b [[buffer(1)]], uint i [[thread_position_in_grid]]) {
	uint t = i / 3u;
	float u8 = beside(t8[t], i), n8 = beside(s8[t], i), u10 = beside(t10[t], i), u2 = beside(t2[t], i);
	float u5 = beside(t5[t], i), u6 = beside(t6[t], i), u16 = beside(t16[t], i), n16 = beside(s16[t], i);
	a[i] = uint4(pack_float_to_unorm4x8(float4(u8, 0, 1, u8)), pack_float_to_snorm4x8(float4(n8, -n8, 1, -1)),
		pack_float_to_srgb_unorm4x8(float4(0, 0, 1, u8)), pack_float_to_unorm10a2(float4(u10, 0, u10, u2)));
	b[i] = uint4(pack_float_to_unorm565(float3(u5, u6, u5)), pack_float_to_unorm2x16(float2(u16, 1)),
		pack_float_to_snorm2x16(float2(n16, -n16)), 0);
}
