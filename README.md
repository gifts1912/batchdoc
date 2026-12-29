# Word Mail Merge · BatchDoc

Word Mail Merge — Merge spreadsheet rows into individual Word files. Preview samples and retry failed rows without overwriting files. Local processing on your computer.

[中文使用指南](packages/harness/README.zh.md) · [English guide](packages/harness/README.md) · [Zhiyuan Vision tools](https://www.zhiyuanv.com/software.html?lang=en)

## Try it in DeepSeek Harness

Unzip the kit into your workspace. Choose certificate.docx and roster.xlsx, select id and use {{id}}.docx as the filename. Preview with an empty output folder, confirm and compare 0001 and 0100.

[See the walkthrough](https://www.zhiyuanv.com/en/deepseek-harness-batchdoc-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=batchdoc) · [Practice files](https://www.zhiyuanv.com/assets/harness/certificate-example.zip)

解压到工作区，选择 certificate.docx 和 roster.xlsx。编号列选 id，文件名用 {{id}}.docx。先在空目录预览，再确认生成。对照样张抽查 0001 和 0100。

[操作教程](https://www.zhiyuanv.com/deepseek-harness-batchdoc-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=batchdoc) · [练习包](https://www.zhiyuanv.com/assets/harness/certificate-example.zip)

## Install

```bash
dsh plugin --profile web add dsh-batchdoc
```

Use DeepSeek Harness 0.4.0-rc.1. Choose the profile you run, close it before installation, then restart it. Each profile has its own plugin list.

```bash
dsh plugin --profile web add dsh-batchdoc@0.1.2
```

For Desktop, start it once, quit it fully, then install into its desktop profile.

```bash
dsh plugin --profile desktop add dsh-batchdoc@0.1.2
```

If your registry has not picked up the release or your package manager delays new versions, download the [release archive](https://github.com/gifts1912/batchdoc/releases/download/v0.1.2/dsh-batchdoc-0.1.2.tgz). From the folder containing that file, run the following command for the web profile. Replace web with desktop for the desktop application.

```bash
dsh plugin --profile web add ./dsh-batchdoc-0.1.2.tgz
```

![BatchDoc demo](assets/demo-batchdoc-en.gif)

## Features

- Merge spreadsheet rows into individual Word files
- Preview samples and retry failed rows without overwriting files
- Process files locally without uploading source data

## Example

Open a local workspace in Harness. Click Try Demo in the welcome area to explore the sample in the right panel. For your own work, open the plugin from the document preview toolbar. Use paths relative to the open workspace and review any confirmation in the panel before allowing a write.

Opening More tools requests and caches a list from ZhiyuanV as needed. It sends the plugin name, version, language, host, OS and display settings. Workspace paths, files and conversations stay out of this request.

## Uninstall

Close the running profile before removing the package. Use the same profile you chose when installing.

```bash
dsh plugin --profile web remove dsh-batchdoc
```

## 中文安装

Word 批量套打 · BatchDoc 适用于 DeepSeek Harness 0.4.0-rc.1。网页端和桌面端的插件分别安装。请先关闭对应的应用，按上方步骤安装，重启后点击「体验示例」。可在工作台右上角打开「更多工具」查看产品目录。

## BatchDoc · Word 批量套打

Word 批量套打：把名单逐行套入 Word 模板，先看样张再逐人生成，失败行可补做。批量写入前需确认样张和目录，本机处理。

打开「更多工具」时，插件会按需向智元视界请求并缓存工具清单。请求包含插件名、版本、语言、宿主、系统和展示配置，不含工作区路径、文件或对话内容。

从 Harness 本机工作区的文档预览工具栏进入，右下角可体验内置示例。文件路径相对当前工作区，输出目录需已存在。确认操作请在本机页面执行。

操作顺序　inspect → preview → generate → retry

### 套打步骤

1. 在 Word 的正文、表格、页眉或页脚插入 `{{姓名}}`、`{{id}}`。保证同一个字段使用相同文字样式。照片使用正文中一张替代文字或名称为 `{{photo}}` 的嵌入图片，按文本编号准备 PNG 或 JPEG。
2. 选择检查模板与名单，输入 `letter.docx`、`roster.xlsx`、`id`。Excel 编号列设置为文本。重复或数值型编号不会自动处理。
3. 填写输出文件名 `{{id}}.docx` 和已存在的目录 `out`。模板字段与表头不一致时填 `{"姓名":"学生姓名"}`。下载样张，检查页码、分页和照片，再执行确认。
4. 确认 15 分钟内有效。补做时用原 jobId 和新确认的计划。已交付且未经改动的结果会跳过，冲突需人工处理。不要把模板、名单或输出目录作为不可信来源运行。

## Distribution

The prebuilt Harness plugin is in [packages/harness](packages/harness). See [license terms](packages/harness/LICENSE.md). This independent plugin is published by Zhiyuan Vision.

## Local MCP and CLI

Node.js 24 or newer is required. Inspect the command list before using real files. Run this in a directory you control.

```bash
npx -y batchdoc-mcp@0.1.2 describe
npx -y batchdoc-mcp@0.1.2 serve --open
```

Use `npx -y batchdoc-mcp@0.1.2 mcp` for stdio. To register with one of Cursor, Claude Code or Codex, use `npx -y batchdoc-mcp@0.1.2 install --hosts cursor`, substituting `claude-code` or `codex` as needed. Use `uninstall` with the same host to remove registration. The local panel uses paths relative to the current workspace. Confirm any writes in the panel. The standalone CLI cannot observe live Harness sessions. Skill-only installations have no direct access to your computer.

## 本机使用

在自己的测试工作区中运行，先试用内置示例。需要实时会话的功能只能在支持的 Harness 宿主内使用，独立模式仅处理已提供的本地资料或离线记录。确认写入前请核对范围和目标目录。不要将凭据、私人会话或原始名单粘贴到外部服务。遇到问题时请在 [Issues](https://github.com/gifts1912/batchdoc/issues) 提供版本、复现步骤与脱敏示例。

![BatchDoc 中文示例](assets/demo-batchdoc-zh.gif)

## DeepSeek Harness

[怎样用 Excel 名单批量生成 100 份 Word 证书？](https://www.zhiyuanv.com/deepseek-harness-batchdoc-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=batchdoc) · [教师办公](https://www.zhiyuanv.com/deepseek-harness-teaching-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=batchdoc)

点击「体验示例」。三行里有两行编号相同，先看重复编号提示。 示例只有一行可生成。下载下方的独立练习包，里面是 100 行无重复的合成名单和两份已生成的样张。

[How do I turn 100 Excel rows into individual Word certificates?](https://www.zhiyuanv.com/en/deepseek-harness-batchdoc-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=batchdoc) · [Teacher workflows](https://www.zhiyuanv.com/en/deepseek-harness-teaching-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=batchdoc)

Try the example. Two of the three rows have duplicate IDs. Only one row is ready. The separate practice kit contains 100 synthetic rows with unique IDs and two sample outputs.

[More local tools by Zhiyuan Vision](https://www.zhiyuanv.com/software.html?utm_source=github_crosspromo)
