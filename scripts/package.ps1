$ErrorActionPreference='Stop'
Set-Location "$PSScriptRoot/.."
node scripts/check-discovery.mjs
if($LASTEXITCODE){throw 'Manifest validation failed'}
$m=Get-Content raptor.json -Raw | ConvertFrom-Json
$downloads=@{
 'Raptor-Luncher.zip'='Demarrer.cmd','README.md','Luncher.ps1','Cover.ps1','Detect.ps1','Stores.ps1','Test-Stores.ps1'
 'Raptor-Monitor.zip'='Demarrer.cmd','README.md','server.mjs','metrics.mjs','index.html','simulation.html','test.mjs','test-simulation.mjs'
}
foreach($file in $downloads.Keys){
 $z=[IO.Compression.ZipFile]::OpenRead((Resolve-Path $file))
 try{
  $expected=$downloads[$file]
  if($z.Entries.Count -ne $expected.Count -or (Compare-Object $expected $z.Entries.FullName -CaseSensitive)){throw "Unexpected file in $file"}
  foreach($entry in $z.Entries){
   if($entry.Length -lt 1 -or $entry.Length -gt 2MB){throw $entry.FullName}
   $reader=[IO.StreamReader]::new($entry.Open())
   try{$content=$reader.ReadToEnd()}finally{$reader.Dispose()}
   if($content -match 'discord(app)?\.com/api/webhooks/\d{10,}|gh[pousr]_[A-Za-z0-9]{30,}|BEGIN .*PRIVATE KEY|C:\\Users\\[^\\]+\\'){throw "Review $($entry.FullName)"}
  }
 }finally{$z.Dispose()}
}
$out="dist/$($m.distribution.releaseTag)"
New-Item $out -ItemType Directory -Force | Out-Null
$files=@('index.html','style.css','mark.svg','monitor.png','luncher.png','Raptor-Monitor.zip','Raptor-Luncher.zip','raptor.json','LICENSE','CHANGELOG.md','docs/RAPTOR_HUB.md','README.md','README.fr.md',$m.assets.icon,$m.assets.vector,$m.assets.banner,$m.assets.cover,$m.assets.screenshots[0])
$zip="RaptorPortfolio-Web-$($m.distribution.releaseTag).zip"
$path=Join-Path $pwd "$out/$zip"
$stream=[IO.File]::Create($path)
$z=[IO.Compression.ZipArchive]::new($stream,'Create')
try{
 foreach($f in $files){
  if((Get-Item $f).LinkType){throw "Link refused: $f"}
  $entry=$z.CreateEntry($f)
  $entry.LastWriteTime=[DateTimeOffset]::new(2000,1,1,0,0,0,[TimeSpan]::Zero)
  $dst=$entry.Open()
  try{$dst.Write([IO.File]::ReadAllBytes((Resolve-Path $f)))}finally{$dst.Dispose()}
 }
}finally{$z.Dispose();$stream.Dispose()}
$tmp=New-TemporaryFile
$testRoot="$($tmp.FullName).site"
try{
 [IO.Compression.ZipFile]::ExtractToDirectory($path,$testRoot)
 foreach($f in $files){
  if((Get-FileHash $f).Hash -ne (Get-FileHash "$testRoot/$f").Hash){throw $f}
 }
 if((Get-Content "$testRoot/raptor.json" -Raw | ConvertFrom-Json).version -ne $m.version){throw 'Version mismatch'}
}finally{
 if(Test-Path $testRoot){[IO.Directory]::Delete($testRoot,$true)}
 Remove-Item -LiteralPath $tmp.FullName
}
Copy-Item raptor.json,CHANGELOG.md -Destination $out
$names=$zip,'raptor.json','CHANGELOG.md'
$lines=foreach($n in $names){(Get-FileHash "$out/$n").Hash.ToLowerInvariant()+'  '+$n}
$lines | Set-Content "$out/SHA256SUMS.txt" -Encoding utf8NoBOM
Get-Content "$out/SHA256SUMS.txt"
