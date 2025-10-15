Sub FormatReport()
    '
    ' FormatReport Macro
    ' Formats the active sheet for a sales report.
    '

    ' Set the font and make header row bold
    With Range("A1").CurrentRegion
        .Font.Name = "Calibri"
        .Font.Size = 11
        .Rows(1).Font.Bold = True
        
        ' Auto-fit columns
        .Columns.AutoFit
        
        ' Add borders
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
        
        ' Format the header row with a background color
        .Rows(1).Interior.Color = RGB(200, 200, 200)
        
        ' Format the total row (assuming it's the last row) with a different color
        Dim lastRow As Long
        lastRow = .Rows(.Rows.Count).Row
        .Rows(lastRow).Interior.Color = RGB(230, 230, 230)
        
    End With
    
    ' Center-align the title in A1
    Range("A1").HorizontalAlignment = xlCenter
    Range("A1").Font.Size = 14

End Sub