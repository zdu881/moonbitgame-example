# Rabbit-TEA — Game UI Example

这个小示例展示了如何使用 MoonBit + Rabbit-TEA 构建一个纯 UI（未实现游戏逻辑）的小游戏界面。本 README 针对两类读者：

- MoonBit / Rabbit-TEA 维护者（快速上手）
- 只会 HTML / JavaScript 的前端开发者（如何快速理解和改动视图）

目录结构（重要文件）

- `index.html` — 示例入口页面，通常会引用虚拟模块 `/main.js`（由 `rabbit-tea-vite` 插件在 dev 时提供）。
- `vite.config.js` — Vite 配置，包含 `rabbit-tea-vite` 和 `@tailwindcss/vite` 插件。
- `package.json` — 本示例的依赖与 npm 脚本（`dev`, `build`, `preview`）。
- `moon.mod.json` — MoonBit 模块声明（插件用来发现模块）。
- `main/` — MoonBit 源代码目录：
  - `main.mbt` — 主程序（TEA 风格）：定义 Model / Msg / update / view / startup。
  - `moon.pkg.json` — package 说明（声明与 `Yoorkin/rabbit-tea` 的依赖）。
  - `aliases.mbt` — 视图构造的别名（有时包含辅助 fnalias/typealias）。
- `styles.css` — Tailwind 导入（样式入口）。
- `target/` — MoonBit 编译产物（`target/js/debug/build/...`）。

快速运行（开发模式）

1. 确保 Node 版本 >= 18（建议 v20）。
2. 在 `rabbit-tea-examples/game` 目录下安装依赖：

```bash
cd rabbit-tea-examples/game
npm install
```

3. 启动开发服务器：

```bash
npm run dev
```

访问 http://localhost:5173/ 即可查看页面。开发流程说明：

- `rabbit-tea-vite` 插件会在 dev 启动或文件热更新时运行 `moon build`，并把生成的 JS 复制到项目的 `main.js`（虚拟模块由插件通过 Vite 的 `resolveId`/`load` 提供）。
- 因为本示例使用 MoonBit 生成 JS，`index.html` 通常直接引用 `/main.js`（虚拟模块）。如果你看到页面报错找不到 `/main.js`，请先确认 `node_modules/rabbit-tea-vite/dist/index.js` 中插件没有被意外修改、并且 `moon.mod.json` 位于示例根目录。

给只会 HTML/JS 的开发者的快速入门（如何理解并修改视图）

核心思想：Rabbit-TEA 遵循 The Elm Architecture（TEA）：有一个不可变的 Model（数据），通过 Msg（消息）触发 update（更新函数）来返回新的 Model，并由 view（视图函数）通过 Model 渲染 UI。你可以把这些看成：

- Model = JavaScript 中的状态对象
- Msg = 触发更新的事件（像 action 类型）
- update = 一个函数，根据 Msg 和旧 Model 返回 [Cmd, NewModel]（在本示例中通常是无命令的）
- view = 一个函数，返回 HTML 片段（通过 MoonBit 的 `@html` 构造）

如何快速修改 UI（不熟悉 MoonBit 语法）

1. 找到 `main/main.mbt` 文件：
   - `view` 函数内由 `@html.xxx` 构造 DOM 结构（看起来像函数调用链），例如 `@html.div(class="...",[ ... ])`。
   - 修改 class 或文本会立即反映在页面上（保存后插件会运行 `moon build` 并触发 Vite 热更新）。

2. 简单示例：把 `@html.h2(..., [@html.text("Game Area")])` 改成 `@html.text("Playfield")`，保存，页面将热更新。

3. 如果你只想修改样式，也可以直接编辑 `styles.css`（Tailwind），或者修改 `class` 属性。

如何调试常见问题

- 如果页面无法启动或报错 "Cannot found MoonBit module (moon.mod.json file)"：确认 `moon.mod.json` 在 `rabbit-tea-examples/game` 根目录存在，且 `source` 字段指向 `main`（或你的源码目录）。
- 如果 Vite 控制台报错无法加载 `/main.js`：
  1. 确认 `rabbit-tea-vite` 已安装（`node_modules/rabbit-tea-vite`）。
  2. 本仓库示例中我们修补过 `node_modules/rabbit-tea-vite/dist/index.js` 来确保 `resolveId`/`load` 钩子可用；如果你重装依赖或更新包后失效，需要把补丁合并到上游或使用 postinstall 自动补丁脚本。
- 如果 `moon build` 报错或编译失败：在项目根或示例内直接运行 `moon build`（或插件会自动运行），并查看 `target/js/debug/build/build.output`，该文件包含编译诊断信息（warnings/errors 的 JSON）。

如何给插件或构建流程做永久修复（维护者指引）

1. 上游补丁：把 `rabbit-tea-vite` 的 dist 内被注释掉的 `resolveId`/`load` 恢复到源码中并提交 PR，确保在多种场景下访问 `tempJsPath` 的安全性（文件不存在时返回空字符串或推送编译错误到 Vite overlay）。
2. 临时方案：添加一个 `postinstall` 脚本到本示例 `package.json`，在每次 `npm install` 后应用一个小补丁文件来覆盖 `node_modules/rabbit-tea-vite/dist/index.js`（如果你接受，我可以把脚本写入并提供补丁）。

进一步改进建议

- 增加简单的交互 Msg（Start / Pause / Reset）示例到 `main.mbt`，使得页面不仅外观可见，也展示消息传递与 update 流程。
- 把 MoonBit 构建产物路径标准化，或在 `rabbit-tea-vite` 中增加可配置参数（例如虚拟模块路径、debug/release 目录），以便在大型多包工程中更灵活。

最后的注意事项

- 我们对 `rabbit-tea-vite` 的本地修补使得开发流恢复为：`index.html` 引用 `/main.js`，插件在后端调用 `moon build` 并通过 Vite `resolveId`/`load` 提供当前构建的 JS 内容。
- 如果你计划把该修补长期保留，请考虑把补丁提交为上游 PR 或在项目里加入自动应用补丁的步骤（postinstall）。

需要我为你做的下一步（选项）

- 把这个补丁做成 `postinstall` 并提交到 `package.json`（我可以直接添加并测试）。
- 帮你准备一个发给 `rabbit-tea-vite` 上游的 PR（包括说明和最小可重现示例）。
- 在 `main.mbt` 中添加一个小的交互示例（开始/暂停/得分）以演示 TEA 的工作方式。

选择一个下一步，我会继续实施并验证。
# Game 示例 (UI 模板)

这是一个演示性的小游戏界面模板，使用 MoonBit + Rabbit-TEA + Tailwind CSS。示例只实现静态 UI（背景、居中游戏框、底部介绍），游戏逻辑未实现。

运行：

```bash
cd rabbit-tea-examples/game
moon update
moon add Yoorkin/rabbit-tea
npm i
npm run dev
```

页面说明：
- 背景：使用 Tailwind 渐变背景
- 中心游戏框：白色半透明卡片，内含占位 "Game Area"
- 底部：示例文字说明与操作提示

你可以基于 `main.mbt` 开始添加游戏逻辑（在 `update` 与 `view` 中实现）。
