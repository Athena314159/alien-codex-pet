# Install the portable pet into the current user's native Windows Codex home.
[CmdletBinding()]
param([switch]$Replace)

$ErrorActionPreference = 'Stop'
$petId = 'alien-codex-pet'
$sourceDir = Join-Path $PSScriptRoot $petId
$codexDir = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $env:USERPROFILE '.codex' }
$petsDir = Join-Path $codexDir 'pets'
$target = Join-Path $petsDir $petId

foreach ($file in @('pet.json', 'spritesheet.png')) {
    if (-not (Test-Path -LiteralPath (Join-Path $sourceDir $file) -PathType Leaf)) {
        throw "Missing package file: $file"
    }
}

[void](New-Item -ItemType Directory -Force -Path $petsDir)
$lockPath = Join-Path $codexDir '.alien-codex-pet-install.lock'
try {
    $lock = [System.IO.File]::Open($lockPath, [System.IO.FileMode]::CreateNew)
} catch {
    throw "Could not acquire installation lock: $lockPath"
}

$stage = $null
$backup = $null
try {
    if (Test-Path -LiteralPath $target) {
        $existing = Get-Item -LiteralPath $target -Force
        if ($existing.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
            throw "Refusing to replace a reparse point: $target"
        }
        $identical = $existing.PSIsContainer
        foreach ($file in @('pet.json', 'spritesheet.png')) {
            $installedFile = Join-Path $target $file
            if (-not (Test-Path -LiteralPath $installedFile -PathType Leaf)) {
                $identical = $false
                break
            }
            if ((Get-FileHash -LiteralPath $installedFile -Algorithm SHA256).Hash -ne
                (Get-FileHash -LiteralPath (Join-Path $sourceDir $file) -Algorithm SHA256).Hash) {
                $identical = $false
                break
            }
        }
        if ($identical) {
            Write-Host "Alien Codex Pet v5.2 is already installed at $target"
            return
        }
        if (-not $Replace) {
            throw "A different installation exists at $target. Run again with -Replace to back it up."
        }
    }

    $stage = Join-Path $codexDir ('.alien-pet-stage.' + [guid]::NewGuid().ToString('N'))
    $stagePet = Join-Path $stage $petId
    [void](New-Item -ItemType Directory -Path $stagePet -Force)
    foreach ($file in @('pet.json', 'spritesheet.png')) {
        Copy-Item -LiteralPath (Join-Path $sourceDir $file) -Destination $stagePet
    }

    if (Test-Path -LiteralPath $target) {
        $backupRoot = Join-Path $codexDir 'pet-backups'
        $backup = Join-Path $backupRoot ('alien-codex-pet.' + [guid]::NewGuid().ToString('N'))
        [void](New-Item -ItemType Directory -Path $backup -Force)
        Move-Item -LiteralPath $target -Destination $backup
        Write-Host "Previous installation backed up to: $backup"
    }

    try {
        Move-Item -LiteralPath $stagePet -Destination $target
    } catch {
        if ($backup -and -not (Test-Path -LiteralPath $target)) {
            Move-Item -LiteralPath (Join-Path $backup $petId) -Destination $target
            Write-Host 'Previous installation restored.'
        }
        throw
    }

    Write-Host "Installed Alien Codex Pet v5.2 at: $target"
    Write-Host 'Restart the desktop app or refresh Settings > Pets, then select Alien Codex Pet v5.2.'
} finally {
    if ($stage -and (Test-Path -LiteralPath $stage)) {
        Remove-Item -LiteralPath $stage -Recurse -Force
    }
    $lock.Dispose()
    Remove-Item -LiteralPath $lockPath -Force
}
