# Color wiki headers script
Get-ChildItem 'wiki/venues/*.md' | ForEach-Object {
    $c = Get-Content $_.FullName
    $c = $c -replace '^\*\*Type\*\*: .*', '**Type**: <span style="color: #2ea043; font-weight: bold;">Venue (Stadium)</span>'
    $c | Set-Content $_.FullName
}

Get-ChildItem 'wiki/teams/*.md' | ForEach-Object {
    $c = Get-Content $_.FullName
    $c = $c -replace '^\*\*Type\*\*: .*', '**Type**: <span style="color: #1f6feb; font-weight: bold;">Team</span>'
    $c | Set-Content $_.FullName
}

Get-ChildItem 'wiki/groups/*.md' | ForEach-Object {
    $c = Get-Content $_.FullName
    $c = $c -replace '^\*\*Type\*\*: .*', '**Type**: <span style="color: #d9381e; font-weight: bold;">Group</span>'
    $c | Set-Content $_.FullName
}
Write-Host "Successfully updated wiki headers with color tags."
