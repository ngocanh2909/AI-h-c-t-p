-- Cấp quyền cho web (role anon/authenticated); RLS policies vẫn giới hạn chỉ đọc + thêm
grant usage on schema public to anon, authenticated;
grant select, insert on quizzes, questions, results to anon, authenticated;
grant usage on all sequences in schema public to anon, authenticated;
notify pgrst, 'reload schema';
