# QuizAI – Ứng dụng ôn tập kiểu Quizizz tích hợp AI

Tính năng: tạo bài kiểm tra (thủ công hoặc AI tự sinh câu hỏi), làm bài có đếm giờ và tính điểm theo tốc độ, bảng xếp hạng, AI giải thích câu sai, gia sư AI hỏi đáp.
Dữ liệu lưu trong PostgreSQL (Supabase) nên mọi người dùng chung kho bài.

## Kiến trúc
- `index.html`, `config.js`: web tĩnh, chạy trên GitHub Pages
- `supabase/migrations/`: SQL tạo bảng, **tự chạy** mỗi lần push
- `supabase/functions/ai/`: server AI (Gemini) dùng chung, giữ API key bí mật
- `.github/workflows/deploy.yml`: push lên `main` → chạy migration → deploy hàm AI → deploy web

## Cài đặt một lần
1. Tạo repo GitHub (Public), tải lên toàn bộ thư mục (kể cả thư mục ẩn `.github`).
2. Repo → **Settings → Secrets and variables → Actions → New repository secret**, thêm các secret:
   | Tên | Lấy ở đâu |
   |---|---|
   | `SUPABASE_ACCESS_TOKEN` | supabase.com/dashboard/account/tokens → Generate new token |
   | `SUPABASE_DB_URL` | Supabase → Connect → Session pooler; sao chép URI PostgreSQL và thay `[YOUR-PASSWORD]` bằng mật khẩu database |
   | `GEMINI_API_KEY` | aistudio.google.com → Get API key (miễn phí) |
3. Repo → **Settings → Pages → Source: GitHub Actions**.
4. Tab **Actions** → chọn *Migrate & Deploy* → **Run workflow** (hoặc chỉ cần push code).
   Xong, web có ở `https://<tên>.github.io/<repo>/`.

Muốn thêm/sửa bảng: tạo file mới trong `supabase/migrations/` (vd `20270101000000_them_cot.sql`) rồi push, Actions tự chạy.

## AI
Mặc định mọi người dùng AI chung (Gemini qua hàm Supabase). Nếu hết lượt miễn phí, người dùng có thể nhập key riêng ở ⚙️ (Gemini, Groq hoặc OpenRouter).
Đổi model: Supabase → Edge Functions → Secrets → thêm `GEMINI_MODEL`.

**Không bao giờ** ghi mật khẩu, secret key hay API key vào code. Chỉ để chúng trong GitHub Secrets.
