# Test-NewerVersion: la versió de GitHub és més nova que la de l'app?
$casos = @(
  @('v1.3.0', '1.2.0', $true),
  @('1.2.0', '1.2.0', $false),
  @('v1.10.0', '1.9.9', $true),
  @('1.2', '1.2.0', $false),
  @('1.2.1', '1.2', $true),
  @('v1.1.9', '1.2.0', $false),
  @('2.0.0-beta', '1.9.0', $true),
  @('', '1.2.0', $false),
  @('no', '1.2.0', $false),
  @('V1.2.0 ', '1.2.0', $false)
)
$ok = 0
foreach ($c in $casos) {
  $r = Test-NewerVersion $c[0] $c[1]
  if ($r -eq $c[2]) { $ok++ } else { "FALLA: $($c[0]) > $($c[1]) dona $r" }
}
"$ok de $($casos.Count) proves correctes"
