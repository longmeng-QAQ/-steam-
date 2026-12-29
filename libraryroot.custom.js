/* Aurora Glass —— 主题脚本
 * 职责：
 *  1) 自定义背景图探测（jpg/png/webp 任放一张即可）
 *  2) 给游戏详情页「安装 / 开始游戏」按钮套极光渐变（按按钮文字识别，不依赖 Steam 的哈希类名）
 * 只读本地资源，不联网、不收集数据、不改动 Steam 业务逻辑。
 */
(function () {
	"use strict";

	/* ── 1. 自定义背景图 ─────────────────────────────── */
	var CANDIDATES = [
		"assets/backdrop.jpg",
		"assets/backdrop.png",
		"assets/backdrop.webp"
	];
	var BASE = "/themes/AuroraGlass/";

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

	/* ── 2. 游戏页主按钮：按文字识别，不依赖 Steam 类名 ── */
	var LABELS = [
		"安装", "正在安装", "开始游戏", "启动", "运行", "停止", "更新",
		"Install", "Installing", "Play", "Launch", "Run", "Stop", "Update"
	];
	var LABEL_RE = new RegExp(
		"^\\s*(" + LABELS.map(function (s) {
			return s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
		}).join("|") + ")\\s*$",
		"i"
	);
	var MARK = "ag-action";
	// 只处理“主按钮”：role=button 的 div，或带 DialogButton/Primary 的 button
	var CANDIDATE_SELECTOR = '[role="button"], button';

	function textsOf(el) {
		var t = el.innerText || el.textContent || "";
		return t.replace(/\s+/g, " ").trim();
	}

	function isPrimaryAction(el) {
		if (!el) return false;
		if (el.classList.contains("DialogButton") || el.classList.contains("Primary")) return true;
		var cs = getComputedStyle(el);
		if (cs.backgroundImage && cs.backgroundImage.indexOf("gradient") >= 0) return true;
		var r = el.getBoundingClientRect();
		return r.width >= 100 && r.height >= 32;
	}

	// 只处理尚未标记的元素，绝不移除已加的类，避免反复改动 DOM
	function applyActionButtons() {
		var els = document.querySelectorAll(CANDIDATE_SELECTOR + ":not(.ag-action)");
		for (var i = 0; i < els.length; i++) {
			var el = els[i];
			if (!LABEL_RE.test(textsOf(el))) continue;
			if (!isPrimaryAction(el)) continue;
			el.classList.add(MARK);
		}
	}

	// 轻量节流：只响应新增节点，不用 setInterval
	var scheduled = false;
	function scheduleApply() {
		if (scheduled) return;
		scheduled = true;
		requestAnimationFrame(function () {
			scheduled = false;
			applyActionButtons();
		});
	}

	function startButtonWatcher() {
		applyActionButtons();
		var obs = new MutationObserver(function (muts) {
			for (var i = 0; i < muts.length; i++) {
				if (muts[i].addedNodes && muts[i].addedNodes.length) {
					scheduleApply();
					return;
				}
			}
		});
		obs.observe(document.body, { childList: true, subtree: true });
	}

	/* ── 启动 ─────────────────────────────────────────── */
	function start() {
		if (document.querySelector('link[href*="backdrop.css"]')) {
			applyBackdrop().catch(function () { /* 静默失败，保留极光背景 */ });
		}
		startButtonWatcher();
	}

	if (document.readyState === "loading") {
		document.addEventListener("DOMContentLoaded", start, { once: true });
	} else {
		start();
	}
})();
