Set-Location 'C:\Users\Development\Documents\asm_prog_ex\3_basic_fasm\4_exercises\2_write_code'
if (-not (git rev-parse --is-inside-work-tree 2>$null)) { git init }
$branch = git rev-parse --abbrev-ref HEAD
if ($branch -eq 'HEAD') { git checkout -b main; $branch='main' }
try { git remote get-url origin > $null 2>&1; $hasOrigin = ($LASTEXITCODE -eq 0) } catch { $hasOrigin=$false }
if ($hasOrigin) { git remote set-url origin 'git@github.com:rohansinghsecure-netizen/x86_assembly_practise.git' } else { git remote add origin 'git@github.com:rohansinghsecure-netizen/x86_assembly_practise.git' }

# Stage changes
git add -A

# Commit if possible
git commit -m 'Add workspace files' -a 2>$null
if ($LASTEXITCODE -ne 0) { Write-Output 'commit skipped or no changes' }

# Push to remote
git push -u origin $branch
