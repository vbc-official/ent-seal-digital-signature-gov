import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
