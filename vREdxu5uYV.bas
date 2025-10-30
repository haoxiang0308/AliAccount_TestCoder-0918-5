' VBA функция для вычисления суммы ячеек
Function TotalSum(rng As Range) As Variant
    On Error GoTo ErrorHandler
    Dim cell As Range
    Dim sumTotal As Double
    
    sumTotal = 0
    
    ' Перебираем все ячейки в диапазоне
    For Each cell In rng
        ' Проверяем, является ли значение числовым
        If IsNumeric(cell.Value) Then
            sumTotal = sumTotal + cell.Value
        End If
    Next cell
    
    TotalSum = sumTotal
    Exit Function
    
ErrorHandler:
    TotalSum = CVErr(xlErrValue) ' Возвращаем ошибку, если возникла проблема
End Function