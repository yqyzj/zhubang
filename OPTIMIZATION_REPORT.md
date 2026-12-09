# 湖南筑邦官网 · 全站优化报告（2026-07-12）

> 依据 `改版.md` 建议，对站点（源：`hugo-meiyad/content/`，108 页）逐项完成 5 类优化 + 文案合规修正。
> 构建链路：`content/*.html` → `hugo` → `public/` → 同步根目录（115 个 html 上线）。
> 已做安全备份：`d:\Temp\zhubangmeiyad_bak_20260712_085624\`（可整目录回滚）。

---

## 0. 关键架构决策
- 经检测，首页与内容页是**两套 CSS 模板**，内容页内部还有 **8 个 CSS 变体**、103 个选择器存在冲突重写。
- 因此**没有**用单一共享 CSS（会破坏布局），而是**按变体各生成一个外部 CSS 文件**（`/assets/css/tpl-<md5>.css`，字节级一致 → 零视觉回归）。

---

## 1. 性能优化（资源加载与缓存）
- **CSS 外置**：107 份内联 `<style>` → 9 个共享缓存 CSS 文件（共 ~52KB），HTML 体积整体减少 **~337KB+**。
- **加载策略**：`<link rel="preload" as="style" onload="this.rel='stylesheet'">` + `<noscript>` 兜底，首屏 CSS 并行加载。
- **缓存策略**：新增 `static/.htaccess`（同步到根目录）：
  - 静态资源 `Cache-Control: max-age=31536000, immutable`（文件名即版本）
  - HTML 短缓存 `max-age=3600, must-revalidate`
  - `mod_deflate` Gzip 压缩文本资源
  - 基础安全头：`X-Content-Type-Options` / `X-Frame-Options` / `Referrer-Policy` / `Permissions-Policy`
- JS 因体积极小且涉及交互，保持内联（规避回归风险，非性能瓶颈）。

## 2. SEO 优化（meta / 结构化数据 / 语义化）
- **每页 canonical**（108/108）：如 `https://www.meiyad.com/about-intro.html`。
- **Open Graph 补全**：`og:image` / `og:url` / `og:locale=zh_CN`（原先缺 `og:image`）。
- **Twitter Card**：`summary_large_image` + title/description/image。
- **结构化数据扩展**：在原 `Organization` + `LocalBusiness` 基础上新增 `WebSite`（含 `SearchAction`）与 `BreadcrumbList`（108/108）。
- **一致性修复**：JSON-LD/OG 中 `zhubang.yqes.cn` → `www.meiyad.com`（图片 CDN `img.yqes.cn` 保留）。
- **其他**：`theme-color`、百度/51.la/`img` 的 `preconnect`、`<link rel="sitemap">`；原 title/description/keywords 全部保留。

## 3. 可访问性优化（WCAG）
- **跳转锚点**：`<body>` 后加 `.skip-link`（键盘跳过导航直达 `#main`）。
- **语义化地标**：正文用 `<main id="main" tabindex="-1">` 包裹（108/108）；`<header role="banner">` / `<footer role="contentinfo">`。
- **ARIA**：主导航 `role="navigation" aria-label="主导航"`；悬浮联系窗 `role="complementary" aria-label="联系悬浮窗"`。
- **图片替代文本**：缺失 `alt` 的 `<img>` 补 `alt=""`（装饰图标记）。
- **焦点与动效**：CSS 新增 `:focus-visible` 高亮描边、`@media (prefers-reduced-motion: reduce)` 降级动画。
- 全站无 `<form>/<input>`（CTA 为电话/企业微信悬浮窗），无表单标签缺失问题。

## 4. 响应式优化
- `viewport` 与 `@media (max-width: 768px)` 原已具备；本次补充 `theme-color`、图片 `max-width:100%` 自适应、动效降级，确保各设备视觉与交互一致。

## 5. 代码质量优化（去重 / 可维护）
- **删除 3 个废弃桩文件**：根目录 `header.html` / `footer.html` / `float-widget.html`（md5 相同、无任何引用，属历史冗余）。
- **CSS 去重**：107 份重复内联样式 → 9 个共享缓存 CSS 文件（单点维护）。
- **可维护源**：所有改动落在 Hugo `content/` 源，而非散落 108 个上线文件；`hugo` 一键重建。

---

## 6. 改版.md 文案合规（逐项对照）
| 自检项 | 结果 |
|---|---|
| 全站无「领导品牌」 | ✅ 0 残留 |
| 「一站式」→「全流程」 | ✅ 0 残留 |
| 年限统一「2018 创立 / 深耕湖南 8 年」，无「十余年/10年」 | ✅ 0 残留 |
| 「1200+」→「1000+」 | ✅ 0 残留 |
| 域名统一 `www.meiyad.com` | ✅ 0 残留 |
| 公网手机号收敛、主 CTA 为企业微信 | ✅ 已落地（页脚统一 CTA + 首页主 CTA 改企业微信，手机号收敛为次要渠道） |
| 数据卡「90%」加注「按已结案件统计」 | ✅ 已落地（7 张数据卡） |

---

## 7. 验证结果
- `hugo` 构建 108 页成功；`node scripts/postbuild.mjs` 归一 CRLF。
- 重建 `public/` → 同步根目录。
- **覆盖度**：canonical / og:image / twitter:card / WebSite / Breadcrumb / `<main>` / skip-link / `role=banner` 均 **108/108**。
- **HTML 完整性**：每页 `<main>`/`</main>`/`<header>`/`</header>` 配对平衡；验证令牌页（baidu/ByteDance/sitemap）非内容页，未改动。
- **回归安全**：CSS 按变体字节级外置，未改动任何规则值。

## 8. 续办记录（2026-07-12 续）

### ✅ 本次完成（改版.md 待办 1 & 2）
- **主 CTA 改企业微信**（§0/§1/§8）：
  - 首页 Hero 文案按 §1【改】重写，结尾加「👉 企业微信：筑邦刘英（备注：资质咨询）」。
  - 首页两个主 CTA 按钮（原「📞 立即咨询 13397314358」）改为「企业微信：筑邦刘英」，点击触发 `toggleWechatQR()` 弹出二维码（复用现有悬浮窗逻辑）。
  - **全站 108 页页脚**注入 §8 统一话术 CTA 区（`.cta-band`，含「扫码添加企业微信」按钮）。
  - 修正 2 处与「企业微信为主 CTA」矛盾的旧声明（quan-shengming-zhouqi / shinian-mojian 中「企业微信号已注销」措辞已删除）。
  - 手机号保留为次要渠道（顶部导航、悬浮窗、联系页），符合「收敛」而非「删除」。
- **通过率加注**（§2）：7 张「90%」数据卡下方加「（按已结案件统计）」小字注释；续约率正文（tuoguan 页「超过90%」）不受影响。

### ⏳ 仍待确认 / 已交付
1. **企业微信二维码图**：用户确认现有二维码即「筑邦刘英」真实企微 → **无需替换**，CTA 链路已完整可用。
2. **服务器类型**：已交付等价 `nginx-cache.conf`（根目录），仅当主机为 Nginx 时 include 进 server 块；Apache 用 `.htaccess` 已就绪，无需操作。
3. **第三方目录站**：已交付 `THIRDPARTY_SYNC.md`（根目录），含表述对照表 + 可直接粘贴的统一简介 + 待核对平台清单，你登录各平台后台手工提交即可。

## 9. 续办记录（2026-07-12 第三次）：首页「免费获取资质办理方案」版块全站同步
- **目标**：将首页该版块（微信二维码 + 企业微信 CTA 按钮 + 永州分公司地址/服务时间）复用至所有子页面，保持页眉页脚一致。
- **发现**：107 个子页面原本已各有一份「免费获取资质办理方案」版块，但都是**精简版**（仅标题+描述+电话按钮 `class="cta-btn"`），与首页**完整版**（二维码+企微按钮+地址）不一致。
- **做法**（脚本 `/tmp/sync_cta.py` + `/tmp/sync_cta2.py`，幂等）：
  1. 53 个原本无该版块的子页面 → 注入完整版（自包含 `.lead-cta-section`，内联 `<style>`+手机、不依赖任何 CSS 变体，值对齐首页渐变/金按钮）。
  2. 54 个原本是精简版的子页面 → 整段替换为完整版（正则匹配 `<section class="cta-section">…免费获取资质办理方案…</section>` 替换）。
  3. 首页保持原 class 版完整版（并修掉其 `<img>` 重复 `alt` 属性）。
- **id 处理**：页面原无 `id="contact"` 的注入 `id="contact"`（顺带修复 `shili-bendi-shuangjiachi.html` 失效的 `#contact` 锚点）；原有 `id="contact"` 的 6 页改用 `id="lead-contact"` 避免重复 id。
- **验证（已重建+同步根目录）**：108 页均含「免费获取资质办理方案」；子页 `lead-cta-section`=107；首页 `cta-section`=1；二维码 `gwx.webp` 全站覆盖；精简版电话按钮 0 残留；每页标题/id 均无重复。
