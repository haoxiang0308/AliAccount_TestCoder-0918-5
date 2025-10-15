Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Format headers in row 1
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Cells.EntireColumn.AutoFit
    
    ' Add borders to used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1
    End With
    
    ' Format date columns (if any) - assuming dates might be in columns with "date" in header
    Dim i As Integer
    For i = 1 To ActiveSheet.UsedRange.Columns.Count
        If InStr(LCase(Cells(1, i).Value), "date") > 0 Then
            Columns(i).NumberFormat = "mm/dd/yyyy"
        End If
    Next i
    
    ' Format number columns (if any) - assuming numbers might be in columns with "amount", "price", "cost", "value" in header
    Dim numberFormats As Variant
    numberFormats = Array("amount", "price", "cost", "value", "total")
    Dim j As Integer, k As Integer
    For j = 1 To ActiveSheet.UsedRange.Columns.Count
        For k = 0 To UBound(numberFormats)
            If InStr(LCase(Cells(1, j).Value), numberFormats(k)) > 0 Then
                Columns(j).NumberFormat = "#,##0.00"
                Exit For
            End If
        Next k
    Next j
    
    MsgBox "Worksheet formatting completed successfully!"
End Sub