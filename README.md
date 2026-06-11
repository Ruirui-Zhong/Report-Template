# 通用项目报告 LaTeX 模板

本工程是可复用的项目报告模板，适用于技术报告、中期报告、执行报告等同类项目文档。示例正文为通用占位内容，可直接替换为实际项目材料。

## 文件结构

- `nationalreport.cls`：报告模板类文件，提供文档结构、封面命令、摘要、目录、图表清单等基础功能。
- `report-style.tex`：样式配置文件，集中定义封面、页面布局、一级/二级/三级标题、正文、图片标题、表格标题、三线表和参考文献格式。
- `main.tex`：主控文件，设置报告元信息并组织章节。
- `frontmatter/abstract.tex`：摘要与关键词。
- `chapters/*.tex`：按一级标题拆分的章节正文。
- `references.bib`：BibTeX 参考文献数据库。
- `figures/source/`：图片资源目录。

## 编译方式

```bash
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex
```

当前示例将输出写入 `build/` 目录时，可使用：

```bash
xelatex -interaction=nonstopmode -halt-on-error -output-directory=build main.tex
biber build/main
xelatex -interaction=nonstopmode -halt-on-error -output-directory=build main.tex
xelatex -interaction=nonstopmode -halt-on-error -output-directory=build main.tex
```

如需切换报告类型，可在 `main.tex` 中修改：

```tex
\reporttype{中期报告}
```

或：

```tex
\reporttype{执行报告}
```
