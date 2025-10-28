' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Dim lastRow As Long
    Dim lastCol As Long
    
    ' Set the active worksheet
    Set ws = ActiveSheet
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format header row (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Add borders to used range
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format data rows with alternating colors
    Dim i As Long
    For i = 2 To lastRow Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Format currency columns (assuming columns with "Price" or "Amount" in header)
    Dim j As Long
    For j = 1 To lastCol
        If InStr(UCase(ws.Cells(1, j).Value), "PRICE") > 0 Or _
           InStr(UCase(ws.Cells(1, j).Value), "AMOUNT") > 0 Or _
           InStr(UCase(ws.Cells(1, j).Value), "COST") > 0 Or _
           InStr(UCase(ws.Cells(1, j).Value), "TOTAL") > 0 Then
            ws.Columns(j).NumberFormat = "$#,##0.00"
        End If
    Next j
    
    ' Add a title at the top of the sheet
    ws.Range("A1").Select
    ws.Range("A1").Activate
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub

' Optional: Auto-run the formatting when the workbook opens
' Private Sub Workbook_Open()
'     Call FormatExcelSheet
' End Sub