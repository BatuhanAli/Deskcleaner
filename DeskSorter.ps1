$desktop = [Environment]::GetFolderPath('Desktop')
$desk    = Join-Path $desktop 'Desk'

# make Desk and its file type subfolders
New-Item -ItemType Directory -Path $desk -Force | Out-Null
$txtDir   = Join-Path $desk 'txt'
$pdfDir   = Join-Path $desk 'pdf'
$imgDir   = Join-Path $desk 'images'
$otherDir = Join-Path $desk 'other'
@($txtDir, $pdfDir, $imgDir, $otherDir) | ForEach-Object { New-Item -ItemType Directory -Path $_ -Force | Out-Null }

# image extensions
$imageExts = '.jpg','.jpeg','.png','.gif','.bmp','.tif','.tiff','.webp','.heic','.heif','.svg','.ico','.jfif'

# don't move the script itself since it's on the Desktop
$scriptPath = $null; try { $scriptPath = $MyInvocation.MyCommand.Path } catch {}

Get-ChildItem -LiteralPath $desktop | ForEach-Object {
    if ($_.Name -eq 'Desk') { return }

    if ($_.PSIsContainer) {
        # move whole folders into Desk
        Move-Item -LiteralPath $_.FullName -Destination $desk
        return
    }

    # skip shortcuts
    $ext = [IO.Path]::GetExtension($_.Name)
    if ($ext -and $ext.Equals('.lnk', [StringComparison]::OrdinalIgnoreCase)) { return }

    # skip the script
    if ($scriptPath -and $_.FullName -eq $scriptPath) { return }

    # route files depending on type
    $type = $ext.ToLowerInvariant()
    if ($type -eq '.txt') {
        Move-Item -LiteralPath $_.FullName -Destination $txtDir
    }
    elseif ($type -eq '.pdf') {
        Move-Item -LiteralPath $_.FullName -Destination $pdfDir
    }
    elseif ($imageExts -contains $type) {
        Move-Item -LiteralPath $_.FullName -Destination $imgDir
    }
    else {
        Move-Item -LiteralPath $_.FullName -Destination $otherDir
    }
}