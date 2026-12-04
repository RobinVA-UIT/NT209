# NT209 Lab 4 - Team 2

Báo cáo LaTeX cho `basic-reverse` (ELF 32-bit x86)
## Nội dung

- `report.tex`: mã nguồn LaTeX
- `solver.cpp`: mã C++ giúp sinh password option 3 
- `screenshots/`: nơi chèn ảnh Ghidra/terminal

## Biên dịch

Dùng **XeLaTeX**, chạy 2 lần để cập nhật mục lục và đánh số hình:

```bash
xelatex -interaction=nonstopmode -halt-on-error report.tex
xelatex -interaction=nonstopmode -halt-on-error report.tex
```
Yêu cầu: TeX Live có `fontspec`, `tcolorbox`, `listings`, `tikz` và font `Noto Serif`, `Noto Sans`, `DejaVu Sans Mono`. 
Muốn dùng Overleaf, tải toàn bộ nội dung của ZIP lên và chọn compiler XeLaTeX.


## Thông tin nhóm

- 25520209 — Cao Nguyễn Bảo Chương
- 25521247 — Nguyễn Nhật Khôi Nguyên
- 25521594 — Lương Công Tiến Sơn

Tên PDF: `Lab 4_Nhom2_25520209-25521247-25521594.pdf`.
