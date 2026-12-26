# Latexmk configuration file for AHJZUThesis.

# 时区
$ENV{'TZ'} = 'Asia/Shanghai';

# 使用 XeLaTeX 编译（PDF 生成方式 5）
$pdf_mode = 5;

# 启用 synctex
set_tex_cmds('-synctex=1 %O %S');

# 使用 biber 处理参考文献
$bibtex_use = 2;

# 清理额外文件
$clean_ext .= ' loa cnt';
