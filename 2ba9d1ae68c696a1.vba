Function SumCells(rng As Range) As Double
    ' Function to calculate the sum of cells in a given range
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative version that can be used as a worksheet function
Function WorksheetSum(rng As Range) As Double
    WorksheetSum = Application.WorksheetFunction.Sum(rng)
End Function