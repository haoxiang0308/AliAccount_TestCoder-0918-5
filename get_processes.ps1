# Скрипт PowerShell для получения списка процессов и сохранения в файл со случайным именем

# Генерация случайного имени файла
$randomName = "processes_" + (Get-Random -Maximum 99999) + ".txt"
$outputFile = Join-Path $PSScriptRoot $randomName

# Получение списка процессов и сохранение в файл
Get-Process | Out-File -FilePath $outputFile -Encoding UTF8

Write-Host "Список процессов сохранен в файл: $outputFile"