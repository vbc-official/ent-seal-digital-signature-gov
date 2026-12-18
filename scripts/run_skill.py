#!/usr/bin/env python3
"""Python runner and input validator for ent-seal-digital-signature-gov."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "019",
  "slug": "ent-seal-digital-signature-gov",
  "title": "Quy chế quản lý con dấu doanh nghiệp và Chữ ký số USB Token",
  "description": "Hướng dẫn xây dựng Quy chế quản lý, sử dụng con dấu vật lý và Chữ ký số (USB Token / Remote Signing) trong doanh nghiệp, kiểm soát rủi ro lạm quyền, mất dấu hoặc lộ mã PIN ký số.",
  "category": "Pháp lý Doanh nghiệp & Đăng ký Kinh doanh",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Danh mục con dấu & Chữ ký số",
      "detail": "Số lượng con dấu hiện có (dấu tròn pháp nhân, dấu chi nhánh, dấu treo...) và số lượng USB Token/Chữ ký số từ xa."
    },
    {
      "field": "Cơ cấu nhân sự quản lý",
      "detail": "Chức danh Người đại diện theo pháp luật, bộ phận Văn thư/Hành chính giữ dấu và Kế toán trưởng giữ Token."
    },
    {
      "field": "Phạm vi sử dụng",
      "detail": "Các loại văn bản được phép đóng dấu/ký số (hợp đồng, hóa đơn điện tử, tờ khai thuế, bảo hiểm, ngân hàng)."
    },
    {
      "field": "Quy trình phê duyệt nội bộ",
      "detail": "Yêu cầu về phiếu trình ký hoặc phê duyệt trên hệ thống trước khi đóng dấu/ký số."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm kê và phân loại con dấu, chữ ký số hiện hữu",
      "actions": [
        "Lập danh mục toàn bộ con dấu vật lý (kèm mẫu dấu lưu) và danh sách chứng thư số (nhà cung cấp, số serial, ngày hết hạn).",
        "Xác định mục đích sử dụng riêng cho từng thiết bị (ví dụ: Token A chỉ xuất hóa đơn, Token B dùng nộp thuế và ký hợp đồng điện tử)."
      ]
    },
    {
      "stepTitle": "Thiết lập nguyên tắc phân quyền giữ và sử dụng",
      "actions": [
        "Quy định rõ người chịu trách nhiệm bảo quản vật lý (Văn thư/Kế toán) tách biệt với người có thẩm quyền phê duyệt nội dung ký (Người đại diện theo pháp luật/Người được ủy quyền).",
        "Cấm tuyệt đối việc đóng dấu khống chỉ (đóng dấu lên giấy trắng chưa có nội dung hoặc chưa có chữ ký người có thẩm quyền)."
      ]
    },
    {
      "stepTitle": "Soạn thảo Quy chế quản lý con dấu và Chữ ký số",
      "actions": [
        "Quy định trình tự đề nghị đóng dấu/ký số, sổ theo dõi sử dụng con dấu và nhật ký ký số.",
        "Quy định bảo mật mã PIN USB Token, không chia sẻ mật khẩu qua chat không bảo mật và quy trình đổi mã PIN khi nhân sự phụ trách thay đổi."
      ]
    },
    {
      "stepTitle": "Xây dựng kịch bản xử lý sự cố mất, hỏng hoặc thay đổi thông tin",
      "actions": [
        "Quy trình khi mất con dấu: Lập biên bản, trình báo công an phường/xã (để phòng ngừa rủi ro tranh chấp), thông báo cho đối tác/ngân hàng và khắc dấu mới theo quyết định của công ty.",
        "Quy trình khi mất/lộ Token: Liên hệ ngay nhà cung cấp dịch vụ CA để thu hồi/tạm dừng chứng thư số khẩn cấp."
      ]
    },
    {
      "stepTitle": "Ban hành, tập huấn và bàn giao có biên bản",
      "actions": [
        "Trình Giám đốc/HĐTV/HĐQT ký Quyết định ban hành Quy chế.",
        "Tổ chức ký Biên bản giao nhận và cam kết bảo mật với các cá nhân được giao giữ con dấu và USB Token."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc 2 lớp kiểm soát: Người giữ con dấu/Token không tự ý đóng dấu hoặc bấm ký số nếu chưa có chữ ký/phê duyệt hợp lệ bằng văn bản hoặc hệ thống của Người có thẩm quyền.",
    "Quy định về dấu theo LDN 2020: Doanh nghiệp không còn phải thông báo mẫu dấu với Phòng ĐKKD trước khi sử dụng; việc quản lý và lưu giữ dấu thực hiện theo quy định tại Điều lệ công ty hoặc Quy chế do doanh nghiệp ban hành.",
    "Hiệu lực pháp lý của Chữ ký số: Chữ ký số hợp lệ có giá trị pháp lý tương đương chữ ký tay của cá nhân và con dấu của cơ quan, tổ chức trên thông điệp dữ liệu."
  ],
  "pitfalls": [
    "Giao cả USB Token và mã PIN cho nhân viên kế toán tự do ký hợp đồng hoặc giao dịch ngân hàng mà không có nhật ký kiểm soát.",
    "Để nhân viên cũ nghỉ việc nhưng không thu hồi kịp thời hoặc không đổi mã PIN Token và mật khẩu tài khoản thuế/ngân hàng.",
    "Đóng dấu treo hoặc đóng dấu giáp lai sai quy cách lên hợp đồng nhiều trang, tạo kẽ hở tranh chấp."
  ],
  "checklist": [
    "Quyết định ban hành và toàn văn Quy chế quản lý con dấu và Chữ ký số.",
    "Mẫu Sổ theo dõi đóng dấu và Nhật ký sử dụng chữ ký số.",
    "Mẫu Biên bản bàn giao con dấu và USB Token cho nhân sự phụ trách.",
    "Quy trình ứng phó khẩn cấp khi mất con dấu hoặc lộ/mất USB Token."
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
