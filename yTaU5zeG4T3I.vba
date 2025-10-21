' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Format headers
    With Range("A1:Z1")
        .Font.Bold = True
        .Interior.Color = RGB(55, 96, 146)
        .Font.Color = RGB(255, 255, 255)
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    Columns("A:Z").AutoFit
    
    ' Add borders to data range
    With Range("A1").CurrentRegion.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1
    End With
    
    ' Format numbers in selected columns (example: currency format for column C)
    On Error Resume Next
    Columns("C:C").NumberFormat = "$#,##0.00"
    On Error GoTo 0
    
    ' Format date columns (example: date format for column B)
    On Error Resume Next
    Columns("B:B").NumberFormat = "mm/dd/yyyy"
    On Error GoTo 0
    
    ' Add filter to headers
    Range("A1").CurrentRegion.AutoFilter
    
    ' Set column width for better readability
    Columns("A:A").ColumnWidth = 20
    Columns("B:B").ColumnWidth = 15
    Columns("C:C").ColumnWidth = 15
    
    MsgBox "Excel sheet formatted successfully!"
End Sub