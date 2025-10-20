# Генерация случайного имени файла
$randomFileName = "processes_" + (Get-Random -Maximum 10000) + ".csv"

# Получение списка процессов и сохранение в файл
Get-Process | Export-Csv -Path $randomFileName -NoTypeInformation

Write-Output "Список процессов сохранен в файл: $randomFileName"