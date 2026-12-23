// EXPECT: valid
// An instance is read once: 30 templates that each use the last twice are not 2^30 reads.
template <typename T> constant T v0 = T(1);
template <typename T> constant T v1 = v0<T> + v0<T>;
template <typename T> constant T v2 = v1<T> + v1<T>;
template <typename T> constant T v3 = v2<T> + v2<T>;
template <typename T> constant T v4 = v3<T> + v3<T>;
template <typename T> constant T v5 = v4<T> + v4<T>;
template <typename T> constant T v6 = v5<T> + v5<T>;
template <typename T> constant T v7 = v6<T> + v6<T>;
template <typename T> constant T v8 = v7<T> + v7<T>;
template <typename T> constant T v9 = v8<T> + v8<T>;
template <typename T> constant T v10 = v9<T> + v9<T>;
template <typename T> constant T v11 = v10<T> + v10<T>;
template <typename T> constant T v12 = v11<T> + v11<T>;
template <typename T> constant T v13 = v12<T> + v12<T>;
template <typename T> constant T v14 = v13<T> + v13<T>;
template <typename T> constant T v15 = v14<T> + v14<T>;
template <typename T> constant T v16 = v15<T> + v15<T>;
template <typename T> constant T v17 = v16<T> + v16<T>;
template <typename T> constant T v18 = v17<T> + v17<T>;
template <typename T> constant T v19 = v18<T> + v18<T>;
template <typename T> constant T v20 = v19<T> + v19<T>;
template <typename T> constant T v21 = v20<T> + v20<T>;
template <typename T> constant T v22 = v21<T> + v21<T>;
template <typename T> constant T v23 = v22<T> + v22<T>;
template <typename T> constant T v24 = v23<T> + v23<T>;
template <typename T> constant T v25 = v24<T> + v24<T>;
template <typename T> constant T v26 = v25<T> + v25<T>;
template <typename T> constant T v27 = v26<T> + v26<T>;
template <typename T> constant T v28 = v27<T> + v27<T>;
template <typename T> constant T v29 = v28<T> + v28<T>;
template <typename T> constant T v30 = v29<T> + v29<T>;
kernel void variable_template_chain_valid(device uint *out [[buffer(0)]]) {
	static_assert(v30<uint> == 1073741824u, "chain");
	out[0] = v30<uint> + uint(v30<float>);
}
