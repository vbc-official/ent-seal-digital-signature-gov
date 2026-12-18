#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="019"
SKILL_SLUG="ent-seal-digital-signature-gov"
REPO_URL="https://github.com/vbc-official/ent-seal-digital-signature-gov.git"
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
  printf '  - %s: %s\n' "Danh mục con dấu & Chữ ký số" "Số lượng con dấu hiện có (dấu tròn pháp nhân, dấu chi nhánh, dấu treo...) và số lượng USB Token/Chữ ký số từ xa."
  printf '  - %s: %s\n' "Cơ cấu nhân sự quản lý" "Chức danh Người đại diện theo pháp luật, bộ phận Văn thư/Hành chính giữ dấu và Kế toán trưởng giữ Token."
  printf '  - %s: %s\n' "Phạm vi sử dụng" "Các loại văn bản được phép đóng dấu/ký số (hợp đồng, hóa đơn điện tử, tờ khai thuế, bảo hiểm, ngân hàng)."
  printf '  - %s: %s\n' "Quy trình phê duyệt nội bộ" "Yêu cầu về phiếu trình ký hoặc phê duyệt trên hệ thống trước khi đóng dấu/ký số."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Quyết định ban hành và toàn văn Quy chế quản lý con dấu và Chữ ký số."
  printf '%s\n' "2. [ ] Mẫu Sổ theo dõi đóng dấu và Nhật ký sử dụng chữ ký số."
  printf '%s\n' "3. [ ] Mẫu Biên bản bàn giao con dấu và USB Token cho nhân sự phụ trách."
  printf '%s\n' "4. [ ] Quy trình ứng phó khẩn cấp khi mất con dấu hoặc lộ/mất USB Token."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm kê và phân loại con dấu, chữ ký số hiện hữu"
  printf '   - %s\n' "Lập danh mục toàn bộ con dấu vật lý (kèm mẫu dấu lưu) và danh sách chứng thư số (nhà cung cấp, số serial, ngày hết hạn)."
  printf '   - %s\n' "Xác định mục đích sử dụng riêng cho từng thiết bị (ví dụ: Token A chỉ xuất hóa đơn, Token B dùng nộp thuế và ký hợp đồng điện tử)."
  printf '%s\n' "2. Thiết lập nguyên tắc phân quyền giữ và sử dụng"
  printf '   - %s\n' "Quy định rõ người chịu trách nhiệm bảo quản vật lý (Văn thư/Kế toán) tách biệt với người có thẩm quyền phê duyệt nội dung ký (Người đại diện theo pháp luật/Người được ủy quyền)."
  printf '   - %s\n' "Cấm tuyệt đối việc đóng dấu khống chỉ (đóng dấu lên giấy trắng chưa có nội dung hoặc chưa có chữ ký người có thẩm quyền)."
  printf '%s\n' "3. Soạn thảo Quy chế quản lý con dấu và Chữ ký số"
  printf '   - %s\n' "Quy định trình tự đề nghị đóng dấu/ký số, sổ theo dõi sử dụng con dấu và nhật ký ký số."
  printf '   - %s\n' "Quy định bảo mật mã PIN USB Token, không chia sẻ mật khẩu qua chat không bảo mật và quy trình đổi mã PIN khi nhân sự phụ trách thay đổi."
  printf '%s\n' "4. Xây dựng kịch bản xử lý sự cố mất, hỏng hoặc thay đổi thông tin"
  printf '   - %s\n' "Quy trình khi mất con dấu: Lập biên bản, trình báo công an phường/xã (để phòng ngừa rủi ro tranh chấp), thông báo cho đối tác/ngân hàng và khắc dấu mới theo quyết định của công ty."
  printf '   - %s\n' "Quy trình khi mất/lộ Token: Liên hệ ngay nhà cung cấp dịch vụ CA để thu hồi/tạm dừng chứng thư số khẩn cấp."
  printf '%s\n' "5. Ban hành, tập huấn và bàn giao có biên bản"
  printf '   - %s\n' "Trình Giám đốc/HĐTV/HĐQT ký Quyết định ban hành Quy chế."
  printf '   - %s\n' "Tổ chức ký Biên bản giao nhận và cam kết bảo mật với các cá nhân được giao giữ con dấu và USB Token."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Nguyên tắc 2 lớp kiểm soát: Người giữ con dấu/Token không tự ý đóng dấu hoặc bấm ký số nếu chưa có chữ ký/phê duyệt hợp lệ bằng văn bản hoặc hệ thống của Người có thẩm quyền."
  printf '  * %s\n' "Quy định về dấu theo LDN 2020: Doanh nghiệp không còn phải thông báo mẫu dấu với Phòng ĐKKD trước khi sử dụng; việc quản lý và lưu giữ dấu thực hiện theo quy định tại Điều lệ công ty hoặc Quy chế do doanh nghiệp ban hành."
  printf '  * %s\n' "Hiệu lực pháp lý của Chữ ký số: Chữ ký số hợp lệ có giá trị pháp lý tương đương chữ ký tay của cá nhân và con dấu của cơ quan, tổ chức trên thông điệp dữ liệu."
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
