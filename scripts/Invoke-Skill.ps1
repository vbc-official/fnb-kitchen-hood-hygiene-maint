<#
.SYNOPSIS
PowerShell runner for standalone skill repository fnb-kitchen-hood-hygiene-maint.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/fnb-kitchen-hood-hygiene-maint'
)

$ErrorActionPreference = 'Stop'
$SkillId = '324'
$SkillSlug = 'fnb-kitchen-hood-hygiene-maint'
$RepoUrl = 'https://github.com/vbc-official/fnb-kitchen-hood-hygiene-maint.git'

$RequiredInputs = @(
    @{ Field = 'Cấu hình hệ thống bếp'; Detail = 'Số lượng bếp Á/Âu/chiên nhúng, chiều dài chụp hút khói, số lượng phin lọc mỡ (Baffle Filter) và công suất quạt hút.' },
    @{ Field = 'Hệ thống thoát nước & bẫy mỡ'; Detail = 'Dung tích bẫy mỡ dưới chậu rửa/sàn bếp, vị trí bể tách mỡ tổng và quy định của tòa nhà (nếu thuê trong TTTM).' },
    @{ Field = 'Danh sách thiết bị lạnh & gas'; Detail = 'Số lượng tủ mát, tủ đông, máy làm đá, van gas tổng và bình chữa cháy chuyên dụng cho dầu mỡ (bình loại F/K hoặc CO2).' },
    @{ Field = 'Nhân sự & nhà thầu vệ sinh'; Detail = 'Phân công nhân viên bếp làm hằng ngày và đơn vị chuyên nghiệp thuê ngoài định kỳ vệ sinh ống khói, hút hầm mỡ.' }
)
$Checklist = @(
    'Lịch trình Master Cleaning Schedule phân chia rõ Daily / Weekly / Monthly / Quarterly cho khu bếp.',
    'Quy trình thao tác chuẩn (SOP) vệ sinh Phin lọc khói, Bẫy mỡ và Máy làm đá.',
    'Bảng kiểm nghiệm thu vệ sinh cuối ca (Kitchen Closing Checklist) có chữ ký Bếp trưởng/Quản lý.',
    'Hồ sơ theo dõi bảo dưỡng định kỳ ống khói và bể tách mỡ phục vụ thanh tra PCCC và Ban quản lý tòa nhà.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quy trình vệ sinh bếp công nghiệp, hệ thống hút khói và bẫy mỡ'
            Category = 'F&B, Nhà hàng, Khách sạn & Du lịch'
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
