/* Aurora Glass —— 主题脚本
 * 职责：给自定义背景图做多格式探测（jpg/png/webp 任放一张即可）。
 * 只读本地资源，不联网、不收集数据、不改动 Steam 业务逻辑。
 */
(function () {
	"use strict";

	var CANDIDATES = [
		"assets/backdrop.jpg",
		"assets/backdrop.png",
		"assets/backdrop.webp"
	];
	var BASE = "/themes/aurora-glass/";

	function probe(url) {
		return new Promise(function (resolve) {
			var img = new Image();
			img.onload = function () { resolve(url); };
			img.onerror = function () { resolve(null); };
			img.src = url;
		});
	}

	async function applyBackdrop() {
		for (var i = 0; i < CANDIDATES.length; i++) {
			var found = await probe(BASE + CANDIDATES[i]);
			if (found) {
				document.documentElement.style.setProperty("--ag-backdrop", 'url("' + found + '")');
				return; // 第一张命中的就用它
			}
		}
	}

	function start() {
		if (!document.querySelector('link[href*="backdrop.css"]')) return; // 未开启自定义背景
		applyBackdrop().catch(function () { /* 静默失败，保留极光背景 */ });
	}

	if (document.readyState === "loading") {
		document.addEventListener("DOMContentLoaded", start, { once: true });
	} else {
		start();
	}
})();
