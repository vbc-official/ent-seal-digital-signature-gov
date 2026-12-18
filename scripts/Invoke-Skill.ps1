<#
.SYNOPSIS
PowerShell runner for standalone skill repository ent-seal-digital-signature-gov.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ent-seal-digital-signature-gov'
)

$ErrorActionPreference = 'Stop'
$SkillId = '019'
$SkillSlug = 'ent-seal-digital-signature-gov'
$RepoUrl = 'https://github.com/vbc-official/ent-seal-digital-signature-gov.git'

$RequiredInputs = @(
    @{ Field = 'Danh mục con dấu & Chữ ký số'; Detail = 'Số lượng con dấu hiện có (dấu tròn pháp nhân, dấu chi nhánh, dấu treo...) và số lượng USB Token/Chữ ký số từ xa.' },
    @{ Field = 'Cơ cấu nhân sự quản lý'; Detail = 'Chức danh Người đại diện theo pháp luật, bộ phận Văn thư/Hành chính giữ dấu và Kế toán trưởng giữ Token.' },
    @{ Field = 'Phạm vi sử dụng'; Detail = 'Các loại văn bản được phép đóng dấu/ký số (hợp đồng, hóa đơn điện tử, tờ khai thuế, bảo hiểm, ngân hàng).' },
    @{ Field = 'Quy trình phê duyệt nội bộ'; Detail = 'Yêu cầu về phiếu trình ký hoặc phê duyệt trên hệ thống trước khi đóng dấu/ký số.' }
)
$Checklist = @(
    'Quyết định ban hành và toàn văn Quy chế quản lý con dấu và Chữ ký số.',
    'Mẫu Sổ theo dõi đóng dấu và Nhật ký sử dụng chữ ký số.',
    'Mẫu Biên bản bàn giao con dấu và USB Token cho nhân sự phụ trách.',
    'Quy trình ứng phó khẩn cấp khi mất con dấu hoặc lộ/mất USB Token.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quy chế quản lý con dấu doanh nghiệp và Chữ ký số USB Token'
            Category = 'Pháp lý Doanh nghiệp & Đăng ký Kinh doanh'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
