# Quy trình vệ sinh bếp công nghiệp, hệ thống hút khói và bẫy mỡ

> **Nhóm chuyên môn:** F&B, Nhà hàng, Khách sạn & Du lịch | **Kho độc lập:** `vbc-official/fnb-kitchen-hood-hygiene-maint` | **Giấy phép:** MIT

Thiết lập lịch trình và quy trình vệ sinh chuyên sâu (Daily - Weekly - Monthly - Quarterly) cho bếp công nghiệp nhà hàng: làm sạch hệ thống chụp hút khói (Kitchen Hood), đường ống gió chống cháy nổ, vệ sinh bẫy mỡ (Grease Trap) chống tắc nghẽn và bảo dưỡng thiết bị lạnh.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quy trình vệ sinh bếp công nghiệp, hệ thống hút khói và bẫy mỡ** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Vận hành bếp nhà hàng, khách sạn, bếp ăn tập thể có công suất nấu nướng lớn, nhiều dầu mỡ chiên xào.
- Khu vực bếp bị ám mùi khói dầu, quạt hút kêu to/yếu dần hoặc đường ống thoát nước bếp thường xuyên bị tắc nghẽn, bốc mùi hôi.
- Chuẩn bị đón đoàn kiểm tra PCCC, ATTP hoặc kiểm tra vệ sinh định kỳ của Ban quản lý tòa nhà / Trung tâm thương mại.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `fnb-kitchen-hood-hygiene-maint` để thực hiện: Quy trình vệ sinh bếp công nghiệp, hệ thống hút khói và bẫy mỡ."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quy trình vệ sinh bếp công nghiệp, hệ thống hút khói và bẫy mỡ."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quy trình vệ sinh bếp công nghiệp, hệ thống hút khói và bẫy mỡ."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Quy định về an toàn Phòng cháy chữa cháy đối với hệ thống chụp hút khói bếp công nghiệp (tích tụ dầu mỡ trong ống gió là nguyên nhân hàng đầu gây cháy lan bếp nhà hàng).
- Quy chuẩn kỹ thuật quốc gia về nước thải sinh hoạt/dịch vụ (QCVN 14:2008/BTNMT) và quy định bắt buộc lắp đặt, vệ sinh bể tách mỡ (Grease Trap) của các tòa nhà/khu đô thị.
- Luật An toàn thực phẩm 55/2010/QH12 về vệ sinh trang thiết bị, dụng cụ tiếp xúc thực phẩm.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Cấu hình hệ thống bếp** | Số lượng bếp Á/Âu/chiên nhúng, chiều dài chụp hút khói, số lượng phin lọc mỡ (Baffle Filter) và công suất quạt hút. |
| **Hệ thống thoát nước & bẫy mỡ** | Dung tích bẫy mỡ dưới chậu rửa/sàn bếp, vị trí bể tách mỡ tổng và quy định của tòa nhà (nếu thuê trong TTTM). |
| **Danh sách thiết bị lạnh & gas** | Số lượng tủ mát, tủ đông, máy làm đá, van gas tổng và bình chữa cháy chuyên dụng cho dầu mỡ (bình loại F/K hoặc CO2). |
| **Nhân sự & nhà thầu vệ sinh** | Phân công nhân viên bếp làm hằng ngày và đơn vị chuyên nghiệp thuê ngoài định kỳ vệ sinh ống khói, hút hầm mỡ. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Cấu hình hệ thống bếp": "<Số lượng bếp Á/Âu/chiên nhúng, chiều dài chụp hú>",
  "Hệ thống thoát nước & bẫy mỡ": "<Dung tích bẫy mỡ dưới chậu rửa/sàn bếp, vị trí b>",
  "Danh sách thiết bị lạnh & gas": "<Số lượng tủ mát, tủ đông, máy làm đá, van gas tổ>",
  "Nhân sự & nhà thầu vệ sinh": "<Phân công nhân viên bếp làm hằng ngày và đơn vị >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Thiết lập lịch vệ sinh hằng ngày (Daily Closing Cleaning)
  - Tháo toàn bộ phin lọc mỡ (Baffle Filters) trên chụp hút khói ngâm nước nóng pha hóa chất tẩy dầu mỡ, chà sạch và để khô trước khi lắp lại.
  - Vệ sinh mặt bếp, kiềng bếp, thay dầu hoặc lọc dầu bếp chiên nhúng, dọn sạch rác tại rọ lọc sàn và lau khô sàn bếp (không để nước đọng qua đêm).

### Bước 2: Thiết lập quy trình vớt mỡ và vệ sinh Bẫy mỡ (Grease Trap) định kỳ
  - Vớt lớp váng mỡ nổi trên ngăn thứ nhất của bẫy mỡ tại chậu rửa hằng ngày hoặc 2-3 ngày/lần (tuyệt đối không xả trực tiếp dầu ăn thừa xuống cống).
  - Tổng vệ sinh, nạo vét toàn bộ các ngăn bẫy mỡ và bổ sung chế phẩm vi sinh phân hủy mỡ 1-2 tuần/lần; thuê xe hút bể tách mỡ tổng 3-6 tháng/lần và lưu biên bản nghiệm thu.

### Bước 3: Bảo dưỡng hệ thống Chụp hút khói và Đường ống gió (Hood & Duct Cleaning)
  - Lau sạch bên trong máng hứng dầu và mặt trong chụp hút khói hằng tuần.
  - Thuê đơn vị chuyên nghiệp tẩy rửa dầu mỡ bám trong đường ống gió (Ductwork) và cánh quạt hút ly tâm định kỳ 3-6 tháng/lần (hoặc 3 tháng/lần với bếp nướng/chiên dầu nhiều) để phòng chống cháy nổ và lấy chứng nhận vệ sinh nộp Ban quản lý tòa nhà.

### Bước 4: Vệ sinh dàn nóng/lạnh thiết bị bảo quản và máy làm đá
  - Vệ sinh bụi bẩn bám trên dàn ngưng (Condenser Coil) của tủ mát, tủ đông mỗi tháng 1 lần để máy giải nhiệt tốt, giữ đúng độ lạnh và tiết kiệm 15-20% tiền điện.
  - Tổng vệ sinh, khử trùng buồng chứa đá và lõi lọc nước của máy làm đá mỗi tháng 1 lần để đảm bảo đá viên sạch đạt chuẩn ATTP.

### Bước 5: Kiểm tra an toàn Gas, PCCC và nghiệm thu cuối ca (Closing Audit)
  - Kiểm tra khóa van gas tổng, kiểm tra đầu dò rò rỉ gas và đảm bảo bình chữa cháy chuyên dụng dầu mỡ luôn sẵn sàng ở lối thoát hiểm bếp.
  - Bếp trưởng hoặc Quản lý ca ký xác nhận vào Bảng kiểm vệ sinh bếp (Kitchen Cleaning Checklist) trước khi tắt đèn ra về.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Tần suất vệ sinh chuẩn: Phin lọc mỡ (Hằng ngày) -> Vớt bẫy mỡ (2-3 ngày/lần) -> Dàn nóng tủ lạnh & Máy làm đá (Hằng tháng) -> Đường ống khói bếp công nghiệp (3-6 tháng/lần).
- Quy tắc đổ dầu ăn thừa: 100% dầu chiên đã qua sử dụng phải đổ vào can/thùng riêng để bán/giao cho đơn vị thu gom tái chế công nghiệp, tuyệt đối không đổ xuống cống gây đông tắc đường ống.
- An toàn cháy dầu mỡ: Tuyệt đối KHÔNG dùng nước để dập lửa cháy chảo dầu hoặc cháy ống hút khói; phải tắt nguồn gas/điện, dùng chăn chống cháy (Fire Blanket) hoặc bình chữa cháy chuyên dụng loại F/K.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Chỉ lau sạch bề mặt chụp hút bên ngoài cho đẹp mắt nhưng bỏ mặc lớp dầu mỡ đóng bánh dày bên trong đường ống gió, dẫn đến bùng phát hỏa hoạn không thể dập tắt.
- [!] Không lắp hoặc lười vớt bẫy mỡ khiến mỡ đóng tảng làm tắc toàn bộ hệ thống thoát nước sàn bếp và bị Ban quản lý tòa nhà phạt nặng.
- [!] Quên vệ sinh dàn nóng tủ mát/tủ đông nằm dưới gầm bếp nóng, khiến lốc máy quá nhiệt, hư hỏng block nén và làm thực phẩm bên trong bị ôi thiu.

### Checklist đầu ra bắt buộc
- [ ] Lịch trình Master Cleaning Schedule phân chia rõ Daily / Weekly / Monthly / Quarterly cho khu bếp.
- [ ] Quy trình thao tác chuẩn (SOP) vệ sinh Phin lọc khói, Bẫy mỡ và Máy làm đá.
- [ ] Bảng kiểm nghiệm thu vệ sinh cuối ca (Kitchen Closing Checklist) có chữ ký Bếp trưởng/Quản lý.
- [ ] Hồ sơ theo dõi bảo dưỡng định kỳ ống khói và bể tách mỡ phục vụ thanh tra PCCC và Ban quản lý tòa nhà.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/fnb-kitchen-hood-hygiene-maint.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\fnb-kitchen-hood-hygiene-maint` (Windows) hoặc `~/.gemini/config/plugins/fnb-kitchen-hood-hygiene-maint` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/fnb-kitchen-hood-hygiene-maint/` vào `.agents/skills/fnb-kitchen-hood-hygiene-maint` hoặc `.claude/skills/fnb-kitchen-hood-hygiene-maint`.

### Cấu trúc tệp trong Repository
```text
fnb-kitchen-hood-hygiene-maint/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/fnb-kitchen-hood-hygiene-maint/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
