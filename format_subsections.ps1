$config = Get-Content -Raw "subsections.json" | ConvertFrom-Json
$outputLines = @()
$outputLines += "    window.SUBSECTION_CONFIG = {"

$keys = $config.psobject.properties.name | Sort-Object
foreach ($key in $keys) {
    $items = $config.$key
    $itemStrings = @()
    foreach ($item in $items) {
        $itemStrings += "        { ""orderCode"": ""$($item.orderCode)"", ""name"": ""$($item.name)"", ""description"": ""$($item.description)"" }"
    }
    $outputLines += "      ""$key"": ["
    $outputLines += $itemStrings -join ",`n"
    if ($key -eq $keys[-1]) {
        $outputLines += "      ]"
    }
    else {
        $outputLines += "      ],"
    }
}

$outputLines += "    };"
$outputLines -join "`n" | Out-File -FilePath "formatted_subsections.js" -Encoding utf8
