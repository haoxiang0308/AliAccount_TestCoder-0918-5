' Функция VBA для вычисления суммы ячеек
Public Function CalculateSum(inputRange As Range) As Double
    Dim currentCell As Range
    Dim runningSum As Double
    
    ' Инициализация суммы
    runningSum = 0
    
    ' Перебор каждой ячейки в заданном диапазоне
    For Each currentCell In inputRange
        ' Проверка, является ли значение числовым
        If IsNumeric(currentCell.Value) And Not IsEmpty(currentCell.Value) Then
            runningSum = runningSum + CDbl(currentCell.Value)
        End If
    Next currentCell
    
    ' Возвращение вычисленной суммы
    CalculateSum = runningSum
End Function

' Дополнительная функция для суммирования только положительных значений
Public Function SumPositiveCells(inputRange As Range) As Double
    Dim cell As Range
    Dim sum As Double
    
    sum = 0
    For Each cell In inputRange
        If IsNumeric(cell.Value) And cell.Value > 0 Then
            sum = sum + CDbl(cell.Value)
        End If
    Next cell
    
    SumPositiveCells = sum
End Function