# AHJZUThesis v0.4

安徽建筑大学学术型硕士学位论文 LaTeX 模板，基于 ctexbook，工程组织参考 SJTUThesis。个人维护的非官方模板，提交前请核对[研究生院撰写要求](https://www.ahjzu.edu.cn/yjsc/12961/list.htm)。
这是我个人和ai制作的非官方自用论文模板，理论上全部交给ai让他把你论文塞进去就行了，模板基于2026年的学院官网论文要求，使用的时候务必以最新学院要求和导师为准。
做这个的目的是减少花在学位论文格式的时间的同时保证格式准确性，这也是选择latex作为编译器的原因，纯代码的论文可以让ai一眼盯真。理想效果是改论文内容的同时格式就调好了。
*按现在ai发展速度可能半年后都不用下这个项目，一个对话就给你现场搓出来了*

[下载完整项目](https://github.com/yangfff0701/AHJZUThesis/archive/refs/heads/main.zip) · [项目使用指南](contents/guide.tex) · [AI 配置指南](AGENTS.md)

## 快速开始

1. 安装 TeX Live（已在 Windows 10 和 TeX Live 2026 下测试）。模板使用宋体、黑体、仿宋、楷体和 Times New Roman。[Overleaf](https://www.overleaf.com/)。
2. 解压整个项目，双击 Compile.bat 或在根目录运行 `latexmk -xelatex main.tex`。这一步不行99%是没有使用xelatex配置项目的原因，让ai给你vscode配置一下。打开 main.pdf，第二章是使用指南，第三章是排版示例。
3. 修改 [setup.tex](setup.tex)，在 contents/ 撰写各章。正式写作时按需移除 main.tex 中载入 guide 和 ch2 的两行，再次编译。理论上不用写这么多.tex,但是ai觉得这样ok。
4. 如需 AI 协助，可直接发送以下提示。

> 请先读项目根目录 AGENTS.md 和 README.md，检查编译环境并试编译。列出需要我提供的论文信息，保留未填写的占位符。修改后核对封面、目录和文献引用，未经确认不要上传我的论文。

## VS Code 配置

安装 LaTeX Workshop，选择 latexmk (xelatex) 配方。若缺少配方，按 Ctrl+Shift+P 打开 Preferences: Open User Settings (JSON)，合并下列设置。已有同名数组时保留原配置，并将新配方放在首位。

```jsonc
{
    // 编译工具定义
    "latex-workshop.latex.tools": [
        {
            "name": "latexmk-xelatex",
            "command": "latexmk",
            "args": [
                "-xelatex",
                "-synctex=1",
                "-interaction=nonstopmode",
                "-file-line-error",
                "%DOC%"
            ]
        }
    ],
    // 编译配方定义
    "latex-workshop.latex.recipes": [
        {
            "name": "latexmk (xelatex)",
            "tools": ["latexmk-xelatex"]
        }
    ],
    // 设置默认配方
    "latex-workshop.latex.recipe.default": "first"
}
```

避免同时开启编辑器和命令行编译。另可参考[入门视频](https://www.bilibili.com/video/BV1Mc411S75c/)和[安装视频](https://www.bilibili.com/video/BV1GcG86METf/)。

## 第三章示例索引

- [公式和引用](contents/ch2.tex) 演示多行推导、分段函数、共用编号、中文期刊、英文专著和网络资源。正式写作时删除入口中的 `\nocite{*}`，只列出引用过的文献。
- [插图](contents/figures-demo.tex) 演示双图、四图和子图引用。可把 tikzpicture 换成宽度为 `\linewidth` 的图片。整张组图计一次，子图单独设标签。
- [表格](contents/tables-demo.tex) 演示合并表头、跨页续表和横向宽表。普通表用 tabularx 和 Y 列均分当前行宽。长表按列数分配宽度并扣除两侧间距，续页重复表头。
- 图名下依次使用 `\ahjzufigurenote{说明}`、`\ahjzufiguresource{作者自绘}`。表底依次使用 `\ahjzutablenote{说明}`、`\ahjzutablesource{作者整理}`。可省略注释，来源按实际情况填写。

## 目录结构

```text
AHJZUThesis/
├── main.tex               # 入口文件
├── setup.tex              # 论文信息、宏包、参考文献配置
├── ahjzuthesis.cls        # 文档类（字体/页边距/页眉/封面等）
├── contents/              # 各章节内容
│   ├── abstract.tex       # 中英文摘要
│   ├── ch1.tex            # 第一章 绪论
│   ├── guide.tex          # 第二章 项目结构与使用方法
│   ├── ch2.tex            # 第三章 模板使用示例（可删除）
│   ├── figures-demo.tex   # 并排子图和多行组图
│   ├── tables-demo.tex    # 复杂表格
│   ├── ch3.tex            # 第四章 实验结果与分析（示例）
│   ├── conclusion.tex     # 结论
│   ├── appendix.tex       # 附录（可选）
│   ├── acknowledgements.tex  # 致谢
│   └── achievements.tex   # 作者简介及读研期间主要科研成果
├── figures/               # 图片（含校徽 AHJZU_Logo_col.png）
├── scans/                 # 签字后的声明/授权/答辩页扫描件（自行创建，已忽略）
├── refs.bib               # 参考文献数据库
├── .latexmkrc             # latexmk 配置
├── Compile.bat            # Windows 编译脚本
└── Makefile               # Linux/macOS 编译
```

## 编译

Windows（推荐）：

```bat
Compile.bat          # 编译生成 main.pdf
Compile.bat clean    # 清理中间文件
Compile.bat cleanall # 清理全部（含 main.pdf）
```

或直接：

```bat
latexmk -xelatex main.tex
```

## 填写论文信息

在 [setup.tex](setup.tex) 的 `\ahjzusetup{ info = { ... } }` 中修改：题名（中英
文）、关键词、分类号、单位代码、学号、申请学位类别、一级/二级学科、作者、导师、
完成时间等。封面与题名页会自动读取这些信息。

## 已实现的格式要点

- 正文小四宋体、行距 20 磅、首行缩进 2 字符。
- 英文、罗马字符采用 Times New Roman 正体；等宽字体为 Courier New。
- 标题：一级“第一章”黑体三号居中；二级“1.1”黑体四号左对齐；三级“1.1.1”黑体小
  四左对齐；段前段后约 1 行。
- 图题、表题和注释均为居中五号黑体，图题在下、表题在上。三线表铺满版芯，表内五号宋体。来源小五宋体，图片来源居中，数据来源左对齐。
- 公式按章编号 `(1-1)(1-2)`。
- 参考文献 GB/T 7714-2015（`biblatex` + `gb7714-2015` + `biber`），正文上标引用
  `\cite{}`、行内引用 `\parencite{}`。
- 页眉从摘要页起，左侧“安徽建筑大学硕士学位论文”，正文右侧一级标题，下为上粗下细
  文武线；页码底部居中，前言大写罗马数字、正文阿拉伯数字。
- 版芯：左 30mm、右 25mm、上 30mm、下 25mm（`inner=30mm, outer=25mm`）。

## 可调项与说明

- 封面在 `ahjzuthesis.cls` 的 `\makecover` 中：顶部“分类号/密级/单位代码/学号”成列靠右
  对齐（五号）；校徽居中约 115mm 宽；“硕士学位论文”为 48 磅黑体加粗居中；下部信息行三号
  宋体、值框等宽下划线两侧对齐并靠近页底。题名和副标题分行。
- 前置页字号对齐 Word 规范示例：题名页中/英文题名小二（18pt）、信息三号（16pt）加粗等宽
  下划线；答辩页与声明/授权书正文四号（14pt），声明/授权书标题小二（18pt）。
- 摘要页含“图/表/参 数量 + 分类号”统计行（两遍编译后自动更新）。
- 封面为首页版心（四边 30mm），正文为版芯（30/25/30/25）。
- 独创性声明与版权使用授权书排在同一页。
- 附录标题当前为“附录 A”，若需“附录A”可调整 `\ctexset` 中 `appendix` 相关格式。
- 公式目前为居中且编号靠右；规范（试行）第 4 条提及“公式首行从第五个中文字符起排、
  不宜居中”，如需严格对齐可后续改为 `fleqn` 并设置缩进。
- 宋体无粗体，已启用 `\xeCJKsetup{AutoFakeBold=true}` 做伪粗体。
- 封面字段按 Word 规范示例：分类号、密级、单位代码、学号、论文题目、申请学位类
  别、一级学科名称、二级学科名称、作者姓名、导师姓名、完成时间。
- 答辩页、独创性声明、版权使用授权书目前为排版版（含签字空位）；正式提交前建议把
  签字后的扫描件放到 `scans/`，并将对应页改为插入扫描件。
- 当前仅支持学术型硕士。图录、表录在目录之后，附录在全文最后。

后续计划包括zetero的导入教学，盲审？
