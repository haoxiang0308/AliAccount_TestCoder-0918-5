' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers
    With ws.Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Add borders
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1
    End With
    
    ' Format date columns if any
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Format numbers with thousand separators
    Dim numRange As Range
    Set numRange = ws.UsedRange.SpecialCells(xlCellTypeConstants, xlNumbers)
    If Not numRange Is Nothing Then
        numRange.NumberFormat = "#,##0.00"
    End If
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub