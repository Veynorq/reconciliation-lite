# Veynorq Reconciliation Lite v0.1.0
# Free educational trial. No network access, no writes to source files.
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$Left,[Parameter(Mandatory=$true)][string]$Right)
$ErrorActionPreference = 'Stop'
$inv = [Globalization.CultureInfo]::InvariantCulture
function Read-Input([string]$Path) {
    $rows = @(Import-Csv -LiteralPath $Path -Encoding UTF8)
    if ($rows.Count -lt 1 -or $rows.Count -gt 10) { throw "Trial accepts 1 to 10 data rows per CSV." }
    $dict = [Collections.Generic.Dictionary[string,decimal]]::new([StringComparer]::Ordinal)
    foreach ($row in $rows) {
        $names = @($row.PSObject.Properties.Name)
        if ($names.Count -ne 2 -or -not ($names -ccontains 'id') -or -not ($names -ccontains 'amount')) {throw "Expected headers: id,amount"}
        $id = [string]$row.id
        $amt = [string]$row.amount
        if ($id -cnotmatch '^[A-Za-z0-9_-]{1,64}$') {throw "Invalid or missing transaction ID."}
        if ($dict.ContainsKey($id)) {throw "Duplicate ID: $id. Review original records."}
        if ($amt -cnotmatch '^-?\d{1,9}(\.\d{1,2})?$') {throw "Invalid USD amount for $id. Use at most two decimal places."}
        $value = [decimal]::Parse($amt,$inv)
        $dict.Add($id,$value)
    }
    return ,$dict
}
$a=Read-Input $Left
$b=Read-Input $Right
$keys=[Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
foreach($k in $a.Keys){$null=$keys.Add($k)}
foreach($k in $b.Keys){$null=$keys.Add($k)}
foreach($k in ($keys | Sort-Object -CaseSensitive)) {
    $hasA=$a.ContainsKey($k)
    $hasB=$b.ContainsKey($k)
    $av=if($hasA){$a[$k]}else{$null}
    $bv=if($hasB){$b[$k]}else{$null}
    $status=if(-not $hasA){'Right only'}elseif(-not $hasB){'Left only'}elseif($av -eq $bv){'Matched'}else{'Amount mismatch'}
    [pscustomobject]@{ID=$k;LeftUSD=$av;RightUSD=$bv;Status=$status}
}
