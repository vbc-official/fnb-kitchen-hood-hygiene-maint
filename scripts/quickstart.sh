#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="324"
SKILL_SLUG="fnb-kitchen-hood-hygiene-maint"
REPO_URL="https://github.com/vbc-official/fnb-kitchen-hood-hygiene-maint.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Cấu hình hệ thống bếp" "Số lượng bếp Á/Âu/chiên nhúng, chiều dài chụp hút khói, số lượng phin lọc mỡ (Baffle Filter) và công suất quạt hút."
  printf '  - %s: %s\n' "Hệ thống thoát nước & bẫy mỡ" "Dung tích bẫy mỡ dưới chậu rửa/sàn bếp, vị trí bể tách mỡ tổng và quy định của tòa nhà (nếu thuê trong TTTM)."
  printf '  - %s: %s\n' "Danh sách thiết bị lạnh & gas" "Số lượng tủ mát, tủ đông, máy làm đá, van gas tổng và bình chữa cháy chuyên dụng cho dầu mỡ (bình loại F/K hoặc CO2)."
  printf '  - %s: %s\n' "Nhân sự & nhà thầu vệ sinh" "Phân công nhân viên bếp làm hằng ngày và đơn vị chuyên nghiệp thuê ngoài định kỳ vệ sinh ống khói, hút hầm mỡ."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Lịch trình Master Cleaning Schedule phân chia rõ Daily / Weekly / Monthly / Quarterly cho khu bếp."
  printf '%s\n' "2. [ ] Quy trình thao tác chuẩn (SOP) vệ sinh Phin lọc khói, Bẫy mỡ và Máy làm đá."
  printf '%s\n' "3. [ ] Bảng kiểm nghiệm thu vệ sinh cuối ca (Kitchen Closing Checklist) có chữ ký Bếp trưởng/Quản lý."
  printf '%s\n' "4. [ ] Hồ sơ theo dõi bảo dưỡng định kỳ ống khói và bể tách mỡ phục vụ thanh tra PCCC và Ban quản lý tòa nhà."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Thiết lập lịch vệ sinh hằng ngày (Daily Closing Cleaning)"
  printf '   - %s\n' "Tháo toàn bộ phin lọc mỡ (Baffle Filters) trên chụp hút khói ngâm nước nóng pha hóa chất tẩy dầu mỡ, chà sạch và để khô trước khi lắp lại."
  printf '   - %s\n' "Vệ sinh mặt bếp, kiềng bếp, thay dầu hoặc lọc dầu bếp chiên nhúng, dọn sạch rác tại rọ lọc sàn và lau khô sàn bếp (không để nước đọng qua đêm)."
  printf '%s\n' "2. Thiết lập quy trình vớt mỡ và vệ sinh Bẫy mỡ (Grease Trap) định kỳ"
  printf '   - %s\n' "Vớt lớp váng mỡ nổi trên ngăn thứ nhất của bẫy mỡ tại chậu rửa hằng ngày hoặc 2-3 ngày/lần (tuyệt đối không xả trực tiếp dầu ăn thừa xuống cống)."
  printf '   - %s\n' "Tổng vệ sinh, nạo vét toàn bộ các ngăn bẫy mỡ và bổ sung chế phẩm vi sinh phân hủy mỡ 1-2 tuần/lần; thuê xe hút bể tách mỡ tổng 3-6 tháng/lần và lưu biên bản nghiệm thu."
  printf '%s\n' "3. Bảo dưỡng hệ thống Chụp hút khói và Đường ống gió (Hood & Duct Cleaning)"
  printf '   - %s\n' "Lau sạch bên trong máng hứng dầu và mặt trong chụp hút khói hằng tuần."
  printf '   - %s\n' "Thuê đơn vị chuyên nghiệp tẩy rửa dầu mỡ bám trong đường ống gió (Ductwork) và cánh quạt hút ly tâm định kỳ 3-6 tháng/lần (hoặc 3 tháng/lần với bếp nướng/chiên dầu nhiều) để phòng chống cháy nổ và lấy chứng nhận vệ sinh nộp Ban quản lý tòa nhà."
  printf '%s\n' "4. Vệ sinh dàn nóng/lạnh thiết bị bảo quản và máy làm đá"
  printf '   - %s\n' "Vệ sinh bụi bẩn bám trên dàn ngưng (Condenser Coil) của tủ mát, tủ đông mỗi tháng 1 lần để máy giải nhiệt tốt, giữ đúng độ lạnh và tiết kiệm 15-20% tiền điện."
  printf '   - %s\n' "Tổng vệ sinh, khử trùng buồng chứa đá và lõi lọc nước của máy làm đá mỗi tháng 1 lần để đảm bảo đá viên sạch đạt chuẩn ATTP."
  printf '%s\n' "5. Kiểm tra an toàn Gas, PCCC và nghiệm thu cuối ca (Closing Audit)"
  printf '   - %s\n' "Kiểm tra khóa van gas tổng, kiểm tra đầu dò rò rỉ gas và đảm bảo bình chữa cháy chuyên dụng dầu mỡ luôn sẵn sàng ở lối thoát hiểm bếp."
  printf '   - %s\n' "Bếp trưởng hoặc Quản lý ca ký xác nhận vào Bảng kiểm vệ sinh bếp (Kitchen Cleaning Checklist) trước khi tắt đèn ra về."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Tần suất vệ sinh chuẩn: Phin lọc mỡ (Hằng ngày) -> Vớt bẫy mỡ (2-3 ngày/lần) -> Dàn nóng tủ lạnh & Máy làm đá (Hằng tháng) -> Đường ống khói bếp công nghiệp (3-6 tháng/lần)."
  printf '  * %s\n' "Quy tắc đổ dầu ăn thừa: 100% dầu chiên đã qua sử dụng phải đổ vào can/thùng riêng để bán/giao cho đơn vị thu gom tái chế công nghiệp, tuyệt đối không đổ xuống cống gây đông tắc đường ống."
  printf '  * %s\n' "An toàn cháy dầu mỡ: Tuyệt đối KHÔNG dùng nước để dập lửa cháy chảo dầu hoặc cháy ống hút khói; phải tắt nguồn gas/điện, dùng chăn chống cháy (Fire Blanket) hoặc bình chữa cháy chuyên dụng loại F/K."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
