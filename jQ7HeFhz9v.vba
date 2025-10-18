' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns (assuming dates might be in columns containing "date" in header)
    Dim i As Integer
    For i = 1 To ws.UsedRange.Columns.Count
        If InStr(LCase(ws.Cells(1, i).Value), "date") > 0 Then
            ws.Columns(i).NumberFormat = "mm/dd/yyyy"
        End If
    Next i
    
    ' Format currency columns (assuming currency might be in columns containing "price", "cost", or "amount" in header)
    For i = 1 To ws.UsedRange.Columns.Count
        If InStr(LCase(ws.Cells(1, i).Value), "price") > 0 Or _
           InStr(LCase(ws.Cells(1, i).Value), "cost") > 0 Or _
           InStr(LCase(ws.Cells(1, i).Value), "amount") > 0 Then
            ws.Columns(i).NumberFormat = "$#,##0.00"
        End If
    Next i
    
    ' Format alternate row colors
    Dim lastRow As Long
    lastRow = ws.UsedRange.Rows.Count
    
    Dim j As Integer
    For j = 2 To lastRow ' Start from row 2 to skip headers
        If j Mod 2 = 0 Then
            ws.Rows(j).Interior.Color = RGB(240, 240, 240) ' Light gray for even rows
        End If
    Next j
    
    MsgBox "Excel sheet formatting completed successfully!"
End Sub