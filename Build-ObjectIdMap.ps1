param(
    [string]$Root    = ".",
    [string]$OutFile = "object-id-map.csv"
)

# 1) AL object declaration (Original VS ID)
#    e.g. table 50449 "Consignee"
$declRx = '(?im)^\s*(table|tableextension|page|pageextension|codeunit|report|reportextension|xmlport|query|enum|enumextension|permissionset|permissionsetextension)\s+(\d+)\b'

# 2) NAV ID comment — SIMPLE and permissive:
#    - Matches:  //12345
#                // 12345,
#                // NAV 12345
#                // NAVID: 12345
#                /* NAV 12345 */
#    We’ll scan line-by-line and take the FIRST number that appears in a comment.
$lineCommentRx = '(?m)//.*?(\d{3,9})'
$blockCommentRx = '(?s)/\*.*?(\d{3,9}).*?\*/'

$rootPath = (Resolve-Path -Path $Root).Path
$files = Get-ChildItem -Path $rootPath -Filter *.al -Recurse -File | Sort-Object FullName

$rows = New-Object System.Collections.Generic.List[object]

foreach ($f in $files) {
    # Read entire file; if it fails, treat as empty
    $text = ""
    try {
        $text = Get-Content -LiteralPath $f.FullName -Raw -ErrorAction Stop
    } catch {}

    # Relative path like .\path\file.al
    $relative = '.' + $f.FullName.Substring($rootPath.Length)

    # ---- Original VS object id from declaration ----
    $originalVS = ''
    if ($text) {
        $decl = [regex]::Match($text, $declRx)
        if ($decl.Success) {
            $originalVS = $decl.Groups[2].Value
        }
    }

    # ---- NAV ID from comments (FIRST number found inside ANY comment) ----
    $navId = ''
    if ($text) {
        # Prefer line comments first (//...)
        $m = [regex]::Match($text, $lineCommentRx)
        if (-not $m.Success) {
            # Fall back to block comments (/* ... */)
            $m = [regex]::Match($text, $blockCommentRx)
        }
        if ($m.Success) {
            # Take digits only; strip any trailing punctuation just in case
            $navId = ($m.Groups[1].Value -replace '[^\d]', '')
        }
    }

    $rows.Add([pscustomobject]@{
        FileName   = $relative
        OriginalVS = $originalVS
        NavId      = $navId
    })
}

$csvPath = Join-Path $rootPath $OutFile
$rows | Export-Csv -NoTypeInformation -Encoding UTF8 -Path $csvPath
Write-Host "Wrote $(($rows | Measure-Object).Count) rows to $csvPath"