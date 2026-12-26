# AHJZUThesis 维护指南

本仓库是安徽建筑大学学术型硕士论文的非官方 LaTeX 模板。默认用中文沟通。先读 README 和 main.tex，检查 git status，保留已有修改。

## 首次配置

1. 在项目根目录检查 xelatex、biber、latexmk 和 Windows 中文字体。使用 UTF-8，路径相对项目根目录。不要写入个人电脑的绝对路径。
2. 先运行 `latexmk -xelatex -halt-on-error main.tex`。若失败，从 main.log 的首个错误和 main.blg 开始检查。避免同时启动多个编译任务。
3. 在 setup.tex 的 ahjzusetup 内填入用户给出的中英文题名、副标题、关键词、学号、作者、导师和专业。未提供的信息保留占位并告知用户。
4. 在 contents/ 中写作，用 main.tex 调整顺序。开始正式论文时按需移除 guide 和 ch2 的载入行，保留示例源文件。删去演示用的 `\nocite{*}` 后只收录实际引用。参考文献保存在 refs.bib。

## 版式与验收

- 样式集中在 ahjzuthesis.cls。保持目录、图录和表录标题一致，图录和表录各有独立跳转点。附录排在最后。
- 参照 contents/figures-demo.tex 和 contents/tables-demo.tex。三线表铺满当前版芯，横向页也用 `\linewidth`。不要整体缩放表格。沿用已有图表注释与来源命令。
- 修改后重新编译，检查未定义引用、重复标签、文字溢出和空白页。将受影响页面渲染成图片检查。确认摘要统计、目录跳转和参考文献编号左对齐。
- 汇报修改文件、编译结果及未解决问题。只在用户要求时提交或推送。发布前检查个人信息、签字扫描件和图片授权，避免公开真实论文资料。
