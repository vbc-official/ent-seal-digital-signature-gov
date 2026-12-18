---
name: ent-seal-digital-signature-gov
description: >-
  Kích hoạt khi: Doanh nghiệp mới thành lập hoặc mở rộng quy mô cần ban hành Quy chế nội bộ quản lý con dấu và chữ ký số. Hướng dẫn xây dựng Quy chế quản lý, sử dụng con dấu vật lý và Chữ ký số (USB Token / Remote Signing) trong doanh nghiệp, kiểm soát rủi ro lạm quyền, mất dấu hoặc lộ mã PIN ký số. Đầu ra: Quyết định ban hành và toàn văn Quy chế quản lý con dấu và Chữ ký số.
---

# Quy chế quản lý con dấu doanh nghiệp và Chữ ký số USB Token

> **Nhóm chuyên môn:** Pháp lý Doanh nghiệp & Đăng ký Kinh doanh | **Repository:** `vbc-official/ent-seal-digital-signature-gov`

## 1. Khi nào kích hoạt
- Doanh nghiệp mới thành lập hoặc mở rộng quy mô cần ban hành Quy chế nội bộ quản lý con dấu và chữ ký số.
- Doanh nghiệp có nhiều con dấu (dấu chính, dấu chi nhánh, dấu chức danh) hoặc giao USB Token cho bộ phận kế toán/hành chính giữ.
- Xảy ra sự cố mất con dấu, hư hỏng con dấu hoặc nhân sự giữ Token nghỉ việc cần quy trình thu hồi và xử lý.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Luật Doanh nghiệp số 59/2020/QH14 (Điều 43 về Dấu của doanh nghiệp - doanh nghiệp tự quyết định loại dấu, số lượng, hình thức và nội dung dấu).
- Luật Giao dịch điện tử số 20/2023/QH15 và Nghị định 23/2025/NĐ-CP (hoặc Nghị định 130/2018/NĐ-CP) về chữ ký số và dịch vụ chứng thực chữ ký số.
- Nghị định 30/2020/NĐ-CP về công tác văn thư (tham chiếu quy chuẩn đóng dấu văn bản).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Danh mục con dấu & Chữ ký số** | Số lượng con dấu hiện có (dấu tròn pháp nhân, dấu chi nhánh, dấu treo...) và số lượng USB Token/Chữ ký số từ xa. |
| **Cơ cấu nhân sự quản lý** | Chức danh Người đại diện theo pháp luật, bộ phận Văn thư/Hành chính giữ dấu và Kế toán trưởng giữ Token. |
| **Phạm vi sử dụng** | Các loại văn bản được phép đóng dấu/ký số (hợp đồng, hóa đơn điện tử, tờ khai thuế, bảo hiểm, ngân hàng). |
| **Quy trình phê duyệt nội bộ** | Yêu cầu về phiếu trình ký hoặc phê duyệt trên hệ thống trước khi đóng dấu/ký số. |

## 4. Quy trình thực hiện từng bước
### Bước 1: Kiểm kê và phân loại con dấu, chữ ký số hiện hữu
  - Lập danh mục toàn bộ con dấu vật lý (kèm mẫu dấu lưu) và danh sách chứng thư số (nhà cung cấp, số serial, ngày hết hạn).
  - Xác định mục đích sử dụng riêng cho từng thiết bị (ví dụ: Token A chỉ xuất hóa đơn, Token B dùng nộp thuế và ký hợp đồng điện tử).

### Bước 2: Thiết lập nguyên tắc phân quyền giữ và sử dụng
  - Quy định rõ người chịu trách nhiệm bảo quản vật lý (Văn thư/Kế toán) tách biệt với người có thẩm quyền phê duyệt nội dung ký (Người đại diện theo pháp luật/Người được ủy quyền).
  - Cấm tuyệt đối việc đóng dấu khống chỉ (đóng dấu lên giấy trắng chưa có nội dung hoặc chưa có chữ ký người có thẩm quyền).

### Bước 3: Soạn thảo Quy chế quản lý con dấu và Chữ ký số
  - Quy định trình tự đề nghị đóng dấu/ký số, sổ theo dõi sử dụng con dấu và nhật ký ký số.
  - Quy định bảo mật mã PIN USB Token, không chia sẻ mật khẩu qua chat không bảo mật và quy trình đổi mã PIN khi nhân sự phụ trách thay đổi.

### Bước 4: Xây dựng kịch bản xử lý sự cố mất, hỏng hoặc thay đổi thông tin
  - Quy trình khi mất con dấu: Lập biên bản, trình báo công an phường/xã (để phòng ngừa rủi ro tranh chấp), thông báo cho đối tác/ngân hàng và khắc dấu mới theo quyết định của công ty.
  - Quy trình khi mất/lộ Token: Liên hệ ngay nhà cung cấp dịch vụ CA để thu hồi/tạm dừng chứng thư số khẩn cấp.

### Bước 5: Ban hành, tập huấn và bàn giao có biên bản
  - Trình Giám đốc/HĐTV/HĐQT ký Quyết định ban hành Quy chế.
  - Tổ chức ký Biên bản giao nhận và cam kết bảo mật với các cá nhân được giao giữ con dấu và USB Token.

## 5. Công thức & Quy tắc kiểm soát
- Nguyên tắc 2 lớp kiểm soát: Người giữ con dấu/Token không tự ý đóng dấu hoặc bấm ký số nếu chưa có chữ ký/phê duyệt hợp lệ bằng văn bản hoặc hệ thống của Người có thẩm quyền.
- Quy định về dấu theo LDN 2020: Doanh nghiệp không còn phải thông báo mẫu dấu với Phòng ĐKKD trước khi sử dụng; việc quản lý và lưu giữ dấu thực hiện theo quy định tại Điều lệ công ty hoặc Quy chế do doanh nghiệp ban hành.
- Hiệu lực pháp lý của Chữ ký số: Chữ ký số hợp lệ có giá trị pháp lý tương đương chữ ký tay của cá nhân và con dấu của cơ quan, tổ chức trên thông điệp dữ liệu.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Giao cả USB Token và mã PIN cho nhân viên kế toán tự do ký hợp đồng hoặc giao dịch ngân hàng mà không có nhật ký kiểm soát.
- [!] Để nhân viên cũ nghỉ việc nhưng không thu hồi kịp thời hoặc không đổi mã PIN Token và mật khẩu tài khoản thuế/ngân hàng.
- [!] Đóng dấu treo hoặc đóng dấu giáp lai sai quy cách lên hợp đồng nhiều trang, tạo kẽ hở tranh chấp.

### Checklist đầu ra bắt buộc
- [ ] Quyết định ban hành và toàn văn Quy chế quản lý con dấu và Chữ ký số.
- [ ] Mẫu Sổ theo dõi đóng dấu và Nhật ký sử dụng chữ ký số.
- [ ] Mẫu Biên bản bàn giao con dấu và USB Token cho nhân sự phụ trách.
- [ ] Quy trình ứng phó khẩn cấp khi mất con dấu hoặc lộ/mất USB Token.
