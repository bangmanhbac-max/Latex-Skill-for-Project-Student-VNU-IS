<p align="center">
  <img src="assets/hero-3d.svg" alt="VNU-IS LaTeX Report Skill 3D Architecture" width="100%" />
</p>

<h1 align="center">VNU-IS LaTeX Report Presentation Skill (Antigravity)</h1>

<p align="center">
  <strong>Global Skill chuyên chuẩn hóa trình bày báo cáo đồ án LaTeX cho sinh viên VNU-IS trên Google Antigravity</strong><br/>
  <em>100% Times New Roman · Không ký tự <code>&amp;</code> · Bảng trắng đen chuẩn · Codebox bo góc · Preview PDF trực tiếp · Xuất Overleaf ZIP</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Antigravity-Global%20Skill-38BDF8?style=for-the-badge" alt="Antigravity Skill" />
  <img src="https://img.shields.io/badge/Engine-pdfLaTeX%20%2B%20XeLaTeX-6366F1?style=for-the-badge" alt="Dual LaTeX Engine" />
  <img src="https://img.shields.io/badge/Mode-Presentation%20Only-10B981?style=for-the-badge" alt="Presentation Only" />
  <img src="https://img.shields.io/badge/Scope-All%20VNU--IS%20Courses-F59E0B?style=for-the-badge" alt="All Courses" />
</p>

---

## Giới thiệu nhanh

**`vnuis-latex-report`** là một **Global Skill chỉ dành riêng cho trình bày báo cáo (Presentation-Only Skill)** trong Antigravity.

- **Không áp đặt nội dung hay mục lục cứng:** Khi bạn mở bất kỳ dự án môn học nào (Blockchain, Mạng máy tính, AI, An toàn thông tin, Cơ sở dữ liệu...), AI sẽ lấy **100% nội dung, mã nguồn và cấu trúc chương mục từ chính dự án hiện tại của bạn**, rồi áp dụng bộ quy tắc trình bày LaTeX chuẩn mực để xuất ra file PDF sạch lỗi và gói ZIP sẵn sàng upload Overleaf.
- **Tự động hỏi thông tin trước khi viết:** Ngay khi nhận lệnh làm báo cáo, AI sẽ chủ động hỏi 3 nhóm thông tin bắt buộc gồm:
  1. **Tiêu đề báo cáo, tên/mã môn học, giảng viên hướng dẫn, lớp/học kỳ, ngôn ngữ báo cáo**
  2. **Danh sách thành viên nhóm và tỷ lệ đóng góp** *(đưa vào Trang 2 riêng, không nhồi vào bìa)*
  3. **Logo trang bìa** *(chọn logo VNU-IS bản nét đi kèm sẵn, gửi ảnh logo riêng, hoặc bỏ logo)*

<p align="center">
  <img src="assets/pipeline-3d.svg" alt="4-Stage Animated Skill Pipeline" width="100%" />
</p>

> [!TIP]
> Kho lưu trữ đi kèm sẵn trang **3D Showcase tương tác bằng WebGL / Three.js** tại [docs/index.html](docs/index.html) để xem mô phỏng cấu trúc không gian 3D trực tiếp trên trình duyệt (hoặc bật GitHub Pages trỏ vào `/docs`).

---

## Bộ quy tắc trình bày được tích hợp mặc định

| Hạng mục | Quy chuẩn áp dụng tự động |
|---|---|
| **Font chữ** | **100% Times New Roman** đồng bộ toàn bài, chạy tốt trên cả `pdfLaTeX` (`tgtermes` + `[T1,T5]`) và `XeLaTeX`, hỗ trợ đầy đủ tiếng Việt có dấu. |
| **Trang bìa và Trang 2** | Bìa viền khung đôi, logo VNU-IS `1077×1200` sắc nét, thông tin môn học dưới tên đề tài, bảng thành viên tách sang Trang 2 riêng, kế tiếp là `Abstract`. |
| **Mục lục tự động** | `Contents`, `List of Figures`, `List of Tables`, `List of Abbreviations` căn giữa tiêu đề, kéo sát mép trên và nén gọn tránh tràn trang lẻ 1–2 dòng. |
| **Quy tắc ký tự & văn phong** | **Cấm hoàn toàn ký tự `&`** trong văn bản, tiêu đề, chú thích và tài liệu tham khảo; không tự ý dùng `\textbf`, `\textit`, `\emph` trong đoạn văn hay ô bảng; không thụt đầu dòng (`parindent=0pt`); không ngắt từ giữa chừng; không gạch nối ghép tính từ tiếng Anh. |
| **Bảng & Hình ảnh** | Bảng **trắng đen cơ bản** căn lề trên tự động (`\@fptop=0pt`), tiêu đề bảng/hình đồng bộ cỡ **`small, bold, italic`**, mỗi chỗ trích dẫn **chỉ 1 nguồn**. |
| **Khối Code & CLI** | Đóng khung bo góc tròn tô màu cú pháp (`tcolorbox` + `listings`), tự động xử lý ngắt trang đẹp và giải thích chi tiết từng phần. |
| **Kiểm lỗi & Preview PDF** | Script `build_and_audit.ps1` quét `AMP_PROSE=0`, `FORMAT_HITS=0`, `MULTI_CITES=0`, biên dịch `pdflatex` (3 lượt) + `xelatex` (2 lượt), đọc ảnh từng trang PDF để kiểm duyệt trực quan trước khi bàn giao kèm file Overleaf `.zip`. |

---

## Hướng dẫn cài đặt về máy tính

### Yêu cầu trước khi cài
1. Đã cài **Google Antigravity** (App, IDE hoặc CLI).
2. Đã cài trình biên dịch LaTeX trên máy để xuất PDF trực tiếp:
   - **Windows:** Cài [MiKTeX](https://miktex.org/download) (nên bật tự động cài package khi thiếu).
   - **macOS:** Cài [MacTeX](https://www.tug.org/mactex/).
   - **Linux (Ubuntu/Debian):** `sudo apt install texlive-full`.

---

### Cách 1: Cài nhanh 1 lệnh (Khuyên dùng)

#### Trên Windows (PowerShell)
```powershell
git clone https://github.com/bangmanhbac-max/Latex-Skill-for-Project-Student-VNU-IS.git
cd Latex-Skill-for-Project-Student-VNU-IS
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

#### Trên macOS / Linux (Terminal)
```bash
git clone https://github.com/bangmanhbac-max/Latex-Skill-for-Project-Student-VNU-IS.git
cd Latex-Skill-for-Project-Student-VNU-IS
chmod +x ./install.sh && ./install.sh
```

> **Hoặc cài chỉ bằng 1 dòng PowerShell không cần cài Git trước:**
> ```powershell
> $tmp = "$env:TEMP\vnuis-skill.zip"; Invoke-WebRequest "https://github.com/bangmanhbac-max/Latex-Skill-for-Project-Student-VNU-IS/archive/refs/heads/main.zip" -OutFile $tmp; Expand-Archive $tmp "$env:TEMP\vnuis-skill" -Force; powershell -ExecutionPolicy Bypass -File "$env:TEMP\vnuis-skill\Latex-Skill-for-Project-Student-VNU-IS-main\install.ps1"
> ```

---

### Cách 2: Cài thủ công không dùng terminal

1. Nhấn nút **Code -> Download ZIP** ở đầu trang GitHub này rồi giải nén.
2. Copy **nguyên thư mục `vnuis-latex-report`** (bên trong có `SKILL.md`, `resources/`, `scripts/`) dán vào đúng đường dẫn Global Skills của Antigravity trên máy bạn:
   - **Windows:** `C:\Users\<TenTaiKhoanWindows>\.gemini\config\skills\vnuis-latex-report\`
   - **macOS / Linux:** `~/.gemini/config/skills/vnuis-latex-report/`
3. Kiểm tra lại bên trong thư mục vừa dán phải có đủ 5 file sau:
   ```text
   vnuis-latex-report/
   ├── SKILL.md
   ├── resources/
   │   ├── cover_template.tex
   │   ├── main_template.tex
   │   └── vnuis_logo.png
   └── scripts/
       └── build_and_audit.ps1
   ```
4. Mở lại **Antigravity** ở bất kỳ thư mục dự án nào — Global Skill sẽ tự động sẵn sàng ngay mà không cần cấu hình thêm!

*(Nếu muốn chỉ dùng riêng cho 1 dự án cụ thể để commit chia sẻ cho cả nhóm qua Git, bạn có thể copy thư mục `vnuis-latex-report/` vào `<du-an-cua-ban>/.agents/skills/vnuis-latex-report/`.)*

---

## Cách sử dụng sau khi cài đặt

1. Mở thư mục dự án bất kỳ của bạn trong **Antigravity**.
2. Gõ trực tiếp **`@vnuis-latex-report`** (chọn từ mục **Rules** trong menu `@`) hoặc nhắn một câu tự nhiên như:
   > *"Dùng `@vnuis-latex-report` viết báo cáo LaTeX cho dự án này và cho tôi xem preview PDF."*
   hoặc:
   > *"Chuyển file báo cáo Word/Markdown này sang LaTeX đẹp kèm preview PDF giúp tôi."*
3. AI sẽ tự động kích hoạt **`vnuis-latex-report`**, hỏi bạn:
   - **Tên đề tài, mã môn, giảng viên, lớp/học kỳ**
   - **Thông tin thành viên nhóm & tỷ lệ đóng góp**
   - **Logo muốn đặt trên bìa** (VNU-IS mặc định hay ảnh riêng)
4. Sau khi bạn xác nhận, AI sẽ tự viết các file `.tex`, biên dịch `pdfLaTeX` + `XeLaTeX`, quét lỗi `&` / định dạng, tự kiểm tra ảnh từng trang PDF rồi trả về link mở PDF xem trước ngay trong IDE kèm file `report_overleaf.zip`.

---

## Cấu trúc kho lưu trữ

```text
Latex-Skill-for-Project-Student-VNU-IS/
├── README.md                         # Tài liệu hướng dẫn cài đặt & sử dụng (file này)
├── install.ps1                       # Script cài tự động 1 click cho Windows
├── install.sh                        # Script cài tự động 1 click cho macOS / Linux
├── assets/
│   ├── hero-3d.svg                   # Hoạt ảnh 3D SVG banner kiến trúc Skill
│   └── pipeline-3d.svg               # Hoạt ảnh 3D SVG quy trình 4 bước
├── docs/
│   └── index.html                    # Giao diện 3D WebGL (Three.js) tương tác trực tiếp
├── rules/
│   └── vnuis-latex-report.md         # Global Rule hỗ trợ gọi nhanh qua @vnuis-latex-report
└── vnuis-latex-report/               # Thư mục Global Skill hoàn chỉnh
    ├── SKILL.md                      # Định nghĩa quy tắc trình bày thuần túy & luồng kiểm duyệt
    ├── resources/
    │   ├── cover_template.tex        # Khuôn trang bìa chuẩn VNU-IS viền đôi
    │   ├── main_template.tex         # Khuôn preamble Times New Roman, codebox, table, TOC
    │   └── vnuis_logo.png            # Logo VNU-IS độ phân giải cao (1077x1200)
    └── scripts/
        └── build_and_audit.ps1       # Script kiểm lỗi quy tắc, compile kép & đóng gói Overleaf ZIP
```
