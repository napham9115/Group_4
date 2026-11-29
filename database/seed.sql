-- =====================================================
-- Sample data for final_group_4 (chạy SAU schema.sql)
-- Mật khẩu của TẤT CẢ tài khoản mẫu: group4final
-- Khóa ngoại dùng CODE: username, type_code, step_code (CT001-S1...),
-- request_code (DR-2026-0001...), document_number
-- =====================================================

SET NAMES utf8mb4;
USE final_group_4;

-- 1. users (admin + cán bộ + 5 sinh viên)
INSERT INTO users (username, password, full_name, email, role, is_active) VALUES
('admin', '$2b$10$OOkx2kk.osR9ppXOXz6M2.HOZg308YSAm5XN0ScBakxf8bW6w6Zia', 'Quản trị hệ thống', 'admin@example.com', 'admin', 1),
('ctsv01', '$2b$10$OOkx2kk.osR9ppXOXz6M2.HOZg308YSAm5XN0ScBakxf8bW6w6Zia', 'Nguyễn Thị Lan', 'ctsv01@example.com', 'ctsv', 1),
('daotao01', '$2b$10$OOkx2kk.osR9ppXOXz6M2.HOZg308YSAm5XN0ScBakxf8bW6w6Zia', 'Trần Văn Minh', 'daotao01@example.com', 'daotao', 1),
('bgh01', '$2b$10$OOkx2kk.osR9ppXOXz6M2.HOZg308YSAm5XN0ScBakxf8bW6w6Zia', 'PGS.TS Lê Quốc Hùng', 'bgh01@example.com', 'bgh', 1),
('SV001', '$2b$10$OOkx2kk.osR9ppXOXz6M2.HOZg308YSAm5XN0ScBakxf8bW6w6Zia', 'Nguyễn Văn An', 'sv001@example.com', 'student', 1),
('SV002', '$2b$10$OOkx2kk.osR9ppXOXz6M2.HOZg308YSAm5XN0ScBakxf8bW6w6Zia', 'Trần Thị Bình', 'sv002@example.com', 'student', 1),
('SV003', '$2b$10$OOkx2kk.osR9ppXOXz6M2.HOZg308YSAm5XN0ScBakxf8bW6w6Zia', 'Lê Minh Cường', 'sv003@example.com', 'student', 1),
('SV004', '$2b$10$OOkx2kk.osR9ppXOXz6M2.HOZg308YSAm5XN0ScBakxf8bW6w6Zia', 'Phạm Thu Dung', 'sv004@example.com', 'student', 1),
('SV005', '$2b$10$OOkx2kk.osR9ppXOXz6M2.HOZg308YSAm5XN0ScBakxf8bW6w6Zia', 'Hoàng Gia Huy', 'sv005@example.com', 'student', 1);

-- 2. document_types (CT001-CT019)
INSERT INTO document_types (type_code, name, language, estimated_days, is_active, template_file_path) VALUES
('CT001', 'Application for Deposit Refund for Graduates and Withdrawn Students', 'en', 3, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202604/Documents/bm13-application-for-deposit-refund-for-graduates-withdrawn-20260407022728-e.doc'),
('CT002', 'Mẫu đơn xin rút học phí', 'vi', 3, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202604/Documents/bm14-mau-don-xin-rut-hoc-phi-20260407022728-e.docx'),
('CT003', 'Tuition Refund Application', 'en', 3, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202604/Documents/bm14-tuition-refund-application-20260407022728-e.docx'),
('CT004', 'Đơn xin rút học phí thừa dành cho người học đã tốt nghiệp hoặc thôi học', 'vi', 3, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202604/Documents/bm15-mau-don-xin-rut-hoc-phi-thua-cho-nguoi-hoc-da-tot-nghiep-thoi-hoc-20260407022728-e.docx'),
('CT005', 'Tuition Refund Application Form for Graduates and Withdrawn Students', 'en', 3, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202604/Documents/bm15-tution-refund-application-form-for-graduates-withdrawn-20260407022728-e.docx'),
('CT006', 'Đơn xin đăng ký phòng tự học', 'vi', 2, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202107/Documents/mau-don-dang-ki-phong-tu-hoc-20210709021516-e.doc'),
('CT007', 'Mẫu đơn xin xác nhận', 'vi', 3, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202107/Documents/mau-don-xin-xac-nhan-20210702085122-e.doc'),
('CT008', 'Đơn xin gia hạn học phí', 'vi', 3, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202604/Documents/bm02-don-xin-gia-han-hoc-phi-vnese-20260407022852-e.doc'),
('CT009', 'Application for Tuition Fee Extension', 'en', 3, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202604/Documents/bm02application-for-tuition-fee-extension-20260407022852-e.doc'),
('CT010', 'Đơn xin quay lại sau bảo lưu', 'vi', 3, 1, 'https://media.isvnu.vn//Media//2_VNU_SinhVien//FolderFunc//202608//Documents/don-xin-quay-lai-sau-bao-luu-20260824104245-e.docx'),
('CT011', 'Đơn xin thôi học', 'vi', 3, 1, 'https://media.isvnu.vn//Media//2_VNU_SinhVien//FolderFunc//202608//Documents/don-xin-thoi-hoc-20260824104245-e.docx'),
('CT012', 'Mẫu đơn xin cấp bảng điểm', 'vi', 3, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202107/Documents/mau-don-xin-cap-bang-diem-20210702084655-e.doc'),
('CT013', 'Mẫu đơn xin công nhận tương đương học phần tín chỉ', 'vi', 5, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202107/Documents/mau-don-xin-cong-nhan-tuong-duong-hoc-phan-tin-chi-20210702084655-e.doc'),
('CT014', 'Đơn xin hoãn thi', 'vi', 3, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202506/Documents/don-xin-hoan-thi-062025-20250620110239-e.pdf'),
('CT015', 'Đơn xin phúc khảo', 'vi', 5, 1, 'https://media.isvnu.vn//Media//2_VNU_SinhVien//FolderFunc//202610//Documents/don-xin-phuc-khao-cap-nhat-102026-20261008090511-e.pdf'),
('CT016', 'Mẫu đơn đăng ký học ngoài hệ thống', 'vi', 3, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202306/Documents/mau-don-dang-ky-hoc-ngoai-he-thong-20230620045831-e.doc'),
('CT017', 'Mẫu đơn hủy đăng ký học ngoài hệ thống', 'vi', 3, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202306/Documents/mau-don-huy-dang-ky-hoc-ngoai-he-thong-20230620045831-e.doc'),
('CT018', 'Đơn đăng ký xét tốt nghiệp - Tiếng Việt', 'vi', 5, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202510/Documents/update-don-dang-ky-xet-tn-20251030021521-e.doc'),
('CT019', 'Graduation Application Form - English', 'en', 5, 1, 'https://media.isvnu.vn//Media/2_VNU_SinhVien/FolderFunc/202601/Documents/01-dt-tn-graduation-application-form-20260129041435-e.doc');

-- 3. workflow_steps (step_code = type_code + -S + số bước)
INSERT INTO workflow_steps (step_code, type_code, step_number, step_name, role_required) VALUES
('CT001-S1', 'CT001', 1, 'Phòng CTSV duyệt', 'ctsv'),
('CT001-S2', 'CT001', 2, 'Ban giám hiệu ký duyệt', 'bgh'),
('CT002-S1', 'CT002', 1, 'Phòng CTSV duyệt', 'ctsv'),
('CT002-S2', 'CT002', 2, 'Ban giám hiệu ký duyệt', 'bgh'),
('CT003-S1', 'CT003', 1, 'Phòng CTSV duyệt', 'ctsv'),
('CT003-S2', 'CT003', 2, 'Ban giám hiệu ký duyệt', 'bgh'),
('CT004-S1', 'CT004', 1, 'Phòng CTSV duyệt', 'ctsv'),
('CT004-S2', 'CT004', 2, 'Ban giám hiệu ký duyệt', 'bgh'),
('CT005-S1', 'CT005', 1, 'Phòng CTSV duyệt', 'ctsv'),
('CT005-S2', 'CT005', 2, 'Ban giám hiệu ký duyệt', 'bgh'),
('CT006-S1', 'CT006', 1, 'Phòng CTSV duyệt', 'ctsv'),
('CT007-S1', 'CT007', 1, 'Phòng CTSV duyệt', 'ctsv'),
('CT007-S2', 'CT007', 2, 'Ban giám hiệu ký duyệt', 'bgh'),
('CT008-S1', 'CT008', 1, 'Phòng CTSV duyệt', 'ctsv'),
('CT008-S2', 'CT008', 2, 'Phòng Đào tạo duyệt', 'daotao'),
('CT008-S3', 'CT008', 3, 'Ban giám hiệu ký duyệt', 'bgh'),
('CT009-S1', 'CT009', 1, 'Phòng CTSV duyệt', 'ctsv'),
('CT009-S2', 'CT009', 2, 'Phòng Đào tạo duyệt', 'daotao'),
('CT009-S3', 'CT009', 3, 'Ban giám hiệu ký duyệt', 'bgh'),
('CT010-S1', 'CT010', 1, 'Phòng Đào tạo duyệt', 'daotao'),
('CT010-S2', 'CT010', 2, 'Ban giám hiệu ký duyệt', 'bgh'),
('CT011-S1', 'CT011', 1, 'Phòng Đào tạo duyệt', 'daotao'),
('CT011-S2', 'CT011', 2, 'Ban giám hiệu ký duyệt', 'bgh'),
('CT012-S1', 'CT012', 1, 'Phòng Đào tạo duyệt', 'daotao'),
('CT012-S2', 'CT012', 2, 'Ban giám hiệu ký duyệt', 'bgh'),
('CT013-S1', 'CT013', 1, 'Phòng Đào tạo duyệt', 'daotao'),
('CT013-S2', 'CT013', 2, 'Ban giám hiệu ký duyệt', 'bgh'),
('CT014-S1', 'CT014', 1, 'Phòng Đào tạo duyệt', 'daotao'),
('CT015-S1', 'CT015', 1, 'Phòng Đào tạo duyệt', 'daotao'),
('CT016-S1', 'CT016', 1, 'Phòng Đào tạo duyệt', 'daotao'),
('CT017-S1', 'CT017', 1, 'Phòng Đào tạo duyệt', 'daotao'),
('CT018-S1', 'CT018', 1, 'Phòng Đào tạo duyệt', 'daotao'),
('CT018-S2', 'CT018', 2, 'Ban giám hiệu ký duyệt', 'bgh'),
('CT019-S1', 'CT019', 1, 'Phòng Đào tạo duyệt', 'daotao'),
('CT019-S2', 'CT019', 2, 'Ban giám hiệu ký duyệt', 'bgh');

-- 4. document_requests (pending = chưa thao tác, processing = đã có thao tác)
INSERT INTO document_requests (request_code, student_username, type_code, purpose, copies_count, status, current_step_code, created_at, completed_at) VALUES
('DR-2026-0001', 'SV001', 'CT001', 'Request for deposit refund after graduation', 1, 'completed', NULL, '2026-10-01 09:00:00', '2026-10-02 09:00:00'),
('DR-2026-0002', 'SV002', 'CT002', 'Request for tuition fee refund', 1, 'pending', 'CT002-S1', '2026-10-02 10:00:00', NULL),
('DR-2026-0003', 'SV003', 'CT003', 'Request for tuition refund', 1, 'processing', 'CT003-S2', '2026-10-03 08:30:00', NULL),
('DR-2026-0004', 'SV004', 'CT004', 'Request for excess tuition refund', 1, 'completed', NULL, '2026-10-04 14:00:00', '2026-10-06 11:00:00'),
('DR-2026-0005', 'SV005', 'CT005', 'Request for tuition refund after withdrawal', 1, 'rejected', NULL, '2026-10-05 09:30:00', NULL),
('DR-2026-0006', 'SV001', 'CT006', 'Register for a self-study room', 1, 'completed', NULL, '2026-10-06 10:00:00', '2026-10-06 16:00:00'),
('DR-2026-0007', 'SV002', 'CT006', 'Register for a self-study room for group study', 1, 'pending', 'CT006-S1', '2026-10-07 13:30:00', NULL),
('DR-2026-0008', 'SV003', 'CT007', 'Request for student status confirmation', 2, 'completed', NULL, '2026-10-08 08:00:00', '2026-10-09 09:00:00'),
('DR-2026-0009', 'SV004', 'CT007', 'Confirmation for internship application', 1, 'processing', 'CT007-S2', '2026-10-09 09:15:00', NULL),
('DR-2026-0010', 'SV005', 'CT008', 'Request for tuition fee extension', 1, 'pending', 'CT008-S1', '2026-10-10 10:30:00', NULL),
('DR-2026-0011', 'SV001', 'CT009', 'Request for tuition fee extension', 1, 'completed', NULL, '2026-10-11 11:00:00', '2026-10-13 10:00:00'),
('DR-2026-0012', 'SV002', 'CT010', 'Request to return after temporary suspension', 1, 'processing', 'CT010-S2', '2026-10-12 14:30:00', NULL),
('DR-2026-0013', 'SV003', 'CT011', 'Request for university withdrawal', 1, 'pending', 'CT011-S1', '2026-10-13 09:00:00', NULL),
('DR-2026-0014', 'SV004', 'CT012', 'Request for academic transcript', 2, 'completed', NULL, '2026-10-14 08:45:00', '2026-10-15 09:00:00'),
('DR-2026-0015', 'SV005', 'CT013', 'Request for credit course equivalency recognition', 1, 'processing', 'CT013-S1', '2026-10-15 10:00:00', NULL),
('DR-2026-0016', 'SV001', 'CT014', 'Request to postpone an examination', 1, 'rejected', NULL, '2026-10-16 13:00:00', NULL),
('DR-2026-0017', 'SV002', 'CT015', 'Request for examination re-marking', 1, 'pending', 'CT015-S1', '2026-10-17 15:00:00', NULL),
('DR-2026-0018', 'SV003', 'CT016', 'Request for course registration outside the system', 1, 'completed', NULL, '2026-10-18 09:30:00', '2026-10-19 09:00:00'),
('DR-2026-0019', 'SV004', 'CT017', 'Request to cancel course registration outside the system', 1, 'pending', 'CT017-S1', '2026-10-19 10:15:00', NULL),
('DR-2026-0020', 'SV005', 'CT018', 'Request for graduation consideration', 1, 'processing', 'CT018-S2', '2026-10-20 14:00:00', NULL);

-- 5. request_attachments
INSERT INTO request_attachments (request_code, file_name, file_path, uploaded_at) VALUES
('DR-2026-0001', 'giay-bao-tot-nghiep.pdf', 'uploads/attachments/dr-2026-0001-giay-bao-tot-nghiep.pdf', '2026-10-01 09:02:00'),
('DR-2026-0002', 'bien-lai-hoc-phi.jpg', 'uploads/attachments/dr-2026-0002-bien-lai-hoc-phi.jpg', '2026-10-02 10:03:00'),
('DR-2026-0005', 'don-thoi-hoc.pdf', 'uploads/attachments/dr-2026-0005-don-thoi-hoc.pdf', '2026-10-05 09:32:00'),
('DR-2026-0009', 'thu-moi-thuc-tap.pdf', 'uploads/attachments/dr-2026-0009-thu-moi-thuc-tap.pdf', '2026-10-09 09:17:00'),
('DR-2026-0015', 'de-cuong-hoc-phan.pdf', 'uploads/attachments/dr-2026-0015-de-cuong-hoc-phan.pdf', '2026-10-15 10:05:00'),
('DR-2026-0016', 'giay-kham-benh.jpg', 'uploads/attachments/dr-2026-0016-giay-kham-benh.jpg', '2026-10-16 13:04:00');

-- 6. request_comments (demo luồng yêu cầu bổ sung)
INSERT INTO request_comments (request_code, username, message, created_at) VALUES
('DR-2026-0015', 'daotao01', 'Vui lòng bổ sung bảng điểm học phần đã học để đối chiếu.', '2026-10-16 10:05:00'),
('DR-2026-0015', 'SV005', 'Em đã đính kèm bảng điểm, mong thầy/cô xem lại giúp em ạ.', '2026-10-16 15:30:00');

-- 7. approvals (timeline duyệt)
INSERT INTO approvals (request_code, step_code, approver_username, action, comment, created_at) VALUES
('DR-2026-0001', 'CT001-S1', 'ctsv01', 'approve', NULL, '2026-10-01 14:00:00'),
('DR-2026-0001', 'CT001-S2', 'bgh01', 'approve', NULL, '2026-10-02 09:00:00'),
('DR-2026-0003', 'CT003-S1', 'ctsv01', 'approve', NULL, '2026-10-04 09:00:00'),
('DR-2026-0004', 'CT004-S1', 'ctsv01', 'approve', NULL, '2026-10-05 10:00:00'),
('DR-2026-0004', 'CT004-S2', 'bgh01', 'approve', NULL, '2026-10-06 11:00:00'),
('DR-2026-0005', 'CT005-S1', 'ctsv01', 'reject', 'Hồ sơ không đủ điều kiện hoàn học phí theo quy định.', '2026-10-06 15:00:00'),
('DR-2026-0006', 'CT006-S1', 'ctsv01', 'approve', NULL, '2026-10-06 16:00:00'),
('DR-2026-0008', 'CT007-S1', 'ctsv01', 'approve', NULL, '2026-10-08 10:30:00'),
('DR-2026-0008', 'CT007-S2', 'bgh01', 'approve', NULL, '2026-10-09 09:00:00'),
('DR-2026-0009', 'CT007-S1', 'ctsv01', 'approve', NULL, '2026-10-10 08:30:00'),
('DR-2026-0011', 'CT009-S1', 'ctsv01', 'approve', NULL, '2026-10-11 14:00:00'),
('DR-2026-0011', 'CT009-S2', 'daotao01', 'approve', NULL, '2026-10-12 09:00:00'),
('DR-2026-0011', 'CT009-S3', 'bgh01', 'approve', NULL, '2026-10-13 10:00:00'),
('DR-2026-0012', 'CT010-S1', 'daotao01', 'approve', NULL, '2026-10-13 10:00:00'),
('DR-2026-0014', 'CT012-S1', 'daotao01', 'approve', NULL, '2026-10-14 11:00:00'),
('DR-2026-0014', 'CT012-S2', 'bgh01', 'approve', NULL, '2026-10-15 09:00:00'),
('DR-2026-0015', 'CT013-S1', 'daotao01', 'request_info', 'Vui lòng bổ sung bảng điểm học phần đã học.', '2026-10-16 10:05:00'),
('DR-2026-0016', 'CT014-S1', 'daotao01', 'reject', 'Đơn nộp sau thời hạn xin hoãn thi theo quy định.', '2026-10-17 09:00:00'),
('DR-2026-0018', 'CT016-S1', 'daotao01', 'approve', NULL, '2026-10-19 09:00:00'),
('DR-2026-0020', 'CT018-S1', 'daotao01', 'approve', NULL, '2026-10-21 10:00:00');

-- 8. issued_documents
INSERT INTO issued_documents (request_code, document_number, issued_date, file_pdf_path, signer_username) VALUES
('DR-2026-0001', '001/HT-ISVNU/2026', '2026-10-02', 'uploads/issued/DR-2026-0001.pdf', 'bgh01'),
('DR-2026-0004', '002/HT-ISVNU/2026', '2026-10-06', 'uploads/issued/DR-2026-0004.pdf', 'bgh01'),
('DR-2026-0006', '003/PTH-ISVNU/2026', '2026-10-06', 'uploads/issued/DR-2026-0006.pdf', 'ctsv01'),
('DR-2026-0008', '004/XN-ISVNU/2026', '2026-10-09', 'uploads/issued/DR-2026-0008.pdf', 'bgh01'),
('DR-2026-0011', '005/GH-ISVNU/2026', '2026-10-13', 'uploads/issued/DR-2026-0011.pdf', 'bgh01'),
('DR-2026-0014', '006/BD-ISVNU/2026', '2026-10-15', 'uploads/issued/DR-2026-0014.pdf', 'bgh01'),
('DR-2026-0018', '007/HNHT-ISVNU/2026', '2026-10-19', 'uploads/issued/DR-2026-0018.pdf', 'daotao01');

-- 9. verification_codes (mã #3 đã thu hồi để demo)
INSERT INTO verification_codes (document_number, code_string, qr_code_path, is_active, created_at, revoked_at) VALUES
('001/HT-ISVNU/2026', 'e981bef7cdd1188bdb5667cadd371ea4', 'uploads/qr/e981bef7cdd1188bdb5667cadd371ea4.png', 1, '2026-10-02 09:00:00', NULL),
('002/HT-ISVNU/2026', '4d000236b9dd2f11cd4e8f2de59066e2', 'uploads/qr/4d000236b9dd2f11cd4e8f2de59066e2.png', 1, '2026-10-06 11:00:00', NULL),
('003/PTH-ISVNU/2026', '1e7dd07ea5e15b770ed704950b5da8ba', 'uploads/qr/1e7dd07ea5e15b770ed704950b5da8ba.png', 0, '2026-10-06 16:00:00', '2026-10-08 09:00:00'),
('004/XN-ISVNU/2026', '5bc4af590328f062382d1b680eb983c5', 'uploads/qr/5bc4af590328f062382d1b680eb983c5.png', 1, '2026-10-09 09:00:00', NULL),
('005/GH-ISVNU/2026', '133c3f7bb42145ae723770619bff50df', 'uploads/qr/133c3f7bb42145ae723770619bff50df.png', 1, '2026-10-13 10:00:00', NULL),
('006/BD-ISVNU/2026', '09331a041d2c6d8ae32df66038f0304a', 'uploads/qr/09331a041d2c6d8ae32df66038f0304a.png', 1, '2026-10-15 09:00:00', NULL),
('007/HNHT-ISVNU/2026', '6e08fc0957ab884975c81c337d563820', 'uploads/qr/6e08fc0957ab884975c81c337d563820.png', 1, '2026-10-19 09:00:00', NULL);

-- 10. notification_logs
INSERT INTO notification_logs (username, related_request_code, title, message, is_read, created_at) VALUES
('SV001', 'DR-2026-0001', 'Giấy tờ đã được cấp', 'Đơn DR-2026-0001 đã hoàn tất. Bạn có thể tải giấy tờ về.', 1, '2026-10-02 09:01:00'),
('SV005', 'DR-2026-0005', 'Đơn bị từ chối', 'Đơn DR-2026-0005 bị từ chối: Hồ sơ không đủ điều kiện hoàn học phí.', 1, '2026-10-06 15:01:00'),
('SV003', 'DR-2026-0003', 'Đơn đang được xử lý', 'Đơn DR-2026-0003 đã được Phòng CTSV duyệt, đang chờ Ban giám hiệu.', 0, '2026-10-04 09:01:00'),
('SV005', 'DR-2026-0015', 'Yêu cầu bổ sung hồ sơ', 'Đơn DR-2026-0015 cần bổ sung bảng điểm học phần đã học.', 0, '2026-10-16 10:06:00'),
('SV001', 'DR-2026-0016', 'Đơn bị từ chối', 'Đơn DR-2026-0016 bị từ chối: Đơn nộp sau thời hạn xin hoãn thi.', 0, '2026-10-17 09:01:00'),
('SV003', 'DR-2026-0018', 'Giấy tờ đã được cấp', 'Đơn DR-2026-0018 đã hoàn tất. Bạn có thể tải giấy tờ về.', 0, '2026-10-19 09:01:00'),
('ctsv01', 'DR-2026-0007', 'Có đơn mới chờ duyệt', 'Đơn DR-2026-0007 đang chờ Phòng CTSV duyệt.', 0, '2026-10-07 13:31:00'),
('daotao01', 'DR-2026-0017', 'Có đơn mới chờ duyệt', 'Đơn DR-2026-0017 đang chờ Phòng Đào tạo duyệt.', 0, '2026-10-17 15:01:00');
