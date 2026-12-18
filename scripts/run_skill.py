#!/usr/bin/env python3
"""Python runner and input validator for fnb-kitchen-hood-hygiene-maint."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "324",
  "slug": "fnb-kitchen-hood-hygiene-maint",
  "title": "Quy trình vệ sinh bếp công nghiệp, hệ thống hút khói và bẫy mỡ",
  "description": "Thiết lập lịch trình và quy trình vệ sinh chuyên sâu (Daily - Weekly - Monthly - Quarterly) cho bếp công nghiệp nhà hàng: làm sạch hệ thống chụp hút khói (Kitchen Hood), đường ống gió chống cháy nổ, vệ sinh bẫy mỡ (Grease Trap) chống tắc nghẽn và bảo dưỡng thiết bị lạnh.",
  "category": "F&B, Nhà hàng, Khách sạn & Du lịch",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Cấu hình hệ thống bếp",
      "detail": "Số lượng bếp Á/Âu/chiên nhúng, chiều dài chụp hút khói, số lượng phin lọc mỡ (Baffle Filter) và công suất quạt hút."
    },
    {
      "field": "Hệ thống thoát nước & bẫy mỡ",
      "detail": "Dung tích bẫy mỡ dưới chậu rửa/sàn bếp, vị trí bể tách mỡ tổng và quy định của tòa nhà (nếu thuê trong TTTM)."
    },
    {
      "field": "Danh sách thiết bị lạnh & gas",
      "detail": "Số lượng tủ mát, tủ đông, máy làm đá, van gas tổng và bình chữa cháy chuyên dụng cho dầu mỡ (bình loại F/K hoặc CO2)."
    },
    {
      "field": "Nhân sự & nhà thầu vệ sinh",
      "detail": "Phân công nhân viên bếp làm hằng ngày và đơn vị chuyên nghiệp thuê ngoài định kỳ vệ sinh ống khói, hút hầm mỡ."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Thiết lập lịch vệ sinh hằng ngày (Daily Closing Cleaning)",
      "actions": [
        "Tháo toàn bộ phin lọc mỡ (Baffle Filters) trên chụp hút khói ngâm nước nóng pha hóa chất tẩy dầu mỡ, chà sạch và để khô trước khi lắp lại.",
        "Vệ sinh mặt bếp, kiềng bếp, thay dầu hoặc lọc dầu bếp chiên nhúng, dọn sạch rác tại rọ lọc sàn và lau khô sàn bếp (không để nước đọng qua đêm)."
      ]
    },
    {
      "stepTitle": "Thiết lập quy trình vớt mỡ và vệ sinh Bẫy mỡ (Grease Trap) định kỳ",
      "actions": [
        "Vớt lớp váng mỡ nổi trên ngăn thứ nhất của bẫy mỡ tại chậu rửa hằng ngày hoặc 2-3 ngày/lần (tuyệt đối không xả trực tiếp dầu ăn thừa xuống cống).",
        "Tổng vệ sinh, nạo vét toàn bộ các ngăn bẫy mỡ và bổ sung chế phẩm vi sinh phân hủy mỡ 1-2 tuần/lần; thuê xe hút bể tách mỡ tổng 3-6 tháng/lần và lưu biên bản nghiệm thu."
      ]
    },
    {
      "stepTitle": "Bảo dưỡng hệ thống Chụp hút khói và Đường ống gió (Hood & Duct Cleaning)",
      "actions": [
        "Lau sạch bên trong máng hứng dầu và mặt trong chụp hút khói hằng tuần.",
        "Thuê đơn vị chuyên nghiệp tẩy rửa dầu mỡ bám trong đường ống gió (Ductwork) và cánh quạt hút ly tâm định kỳ 3-6 tháng/lần (hoặc 3 tháng/lần với bếp nướng/chiên dầu nhiều) để phòng chống cháy nổ và lấy chứng nhận vệ sinh nộp Ban quản lý tòa nhà."
      ]
    },
    {
      "stepTitle": "Vệ sinh dàn nóng/lạnh thiết bị bảo quản và máy làm đá",
      "actions": [
        "Vệ sinh bụi bẩn bám trên dàn ngưng (Condenser Coil) của tủ mát, tủ đông mỗi tháng 1 lần để máy giải nhiệt tốt, giữ đúng độ lạnh và tiết kiệm 15-20% tiền điện.",
        "Tổng vệ sinh, khử trùng buồng chứa đá và lõi lọc nước của máy làm đá mỗi tháng 1 lần để đảm bảo đá viên sạch đạt chuẩn ATTP."
      ]
    },
    {
      "stepTitle": "Kiểm tra an toàn Gas, PCCC và nghiệm thu cuối ca (Closing Audit)",
      "actions": [
        "Kiểm tra khóa van gas tổng, kiểm tra đầu dò rò rỉ gas và đảm bảo bình chữa cháy chuyên dụng dầu mỡ luôn sẵn sàng ở lối thoát hiểm bếp.",
        "Bếp trưởng hoặc Quản lý ca ký xác nhận vào Bảng kiểm vệ sinh bếp (Kitchen Cleaning Checklist) trước khi tắt đèn ra về."
      ]
    }
  ],
  "rules": [
    "Tần suất vệ sinh chuẩn: Phin lọc mỡ (Hằng ngày) -> Vớt bẫy mỡ (2-3 ngày/lần) -> Dàn nóng tủ lạnh & Máy làm đá (Hằng tháng) -> Đường ống khói bếp công nghiệp (3-6 tháng/lần).",
    "Quy tắc đổ dầu ăn thừa: 100% dầu chiên đã qua sử dụng phải đổ vào can/thùng riêng để bán/giao cho đơn vị thu gom tái chế công nghiệp, tuyệt đối không đổ xuống cống gây đông tắc đường ống.",
    "An toàn cháy dầu mỡ: Tuyệt đối KHÔNG dùng nước để dập lửa cháy chảo dầu hoặc cháy ống hút khói; phải tắt nguồn gas/điện, dùng chăn chống cháy (Fire Blanket) hoặc bình chữa cháy chuyên dụng loại F/K."
  ],
  "pitfalls": [
    "Chỉ lau sạch bề mặt chụp hút bên ngoài cho đẹp mắt nhưng bỏ mặc lớp dầu mỡ đóng bánh dày bên trong đường ống gió, dẫn đến bùng phát hỏa hoạn không thể dập tắt.",
    "Không lắp hoặc lười vớt bẫy mỡ khiến mỡ đóng tảng làm tắc toàn bộ hệ thống thoát nước sàn bếp và bị Ban quản lý tòa nhà phạt nặng.",
    "Quên vệ sinh dàn nóng tủ mát/tủ đông nằm dưới gầm bếp nóng, khiến lốc máy quá nhiệt, hư hỏng block nén và làm thực phẩm bên trong bị ôi thiu."
  ],
  "checklist": [
    "Lịch trình Master Cleaning Schedule phân chia rõ Daily / Weekly / Monthly / Quarterly cho khu bếp.",
    "Quy trình thao tác chuẩn (SOP) vệ sinh Phin lọc khói, Bẫy mỡ và Máy làm đá.",
    "Bảng kiểm nghiệm thu vệ sinh cuối ca (Kitchen Closing Checklist) có chữ ký Bếp trưởng/Quản lý.",
    "Hồ sơ theo dõi bảo dưỡng định kỳ ống khói và bể tách mỡ phục vụ thanh tra PCCC và Ban quản lý tòa nhà."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
