Sub ArmazenarDadosEmArrayESalvar()
    Dim dadosArray() As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim nomeArquivo As String
    Dim caminhoArquivo As String
    
    ' Obter a planilha ativa
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Encontrar a última linha e coluna com dados
    ultimaLinha = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    ' Redimensionar o array para armazenar os dados
    ReDim dadosArray(1 To ultimaLinha, 1 To ultimaColuna)
    
    ' Preencher o array com os dados da planilha
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dadosArray(i, j) = ws.Cells(i, j).Value
        Next j
    Next i
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "ddmmyyyy_hhmmss") & "_" & Int(Rnd() * 10000) & ".xlsx"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Criar um novo workbook e colar os dados
    Dim novoWb As Workbook
    Set novoWb = Workbooks.Add
    Dim novaWs As Worksheet
    Set novaWs = novoWb.Sheets(1)
    
    ' Colar os dados do array na nova planilha
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            novaWs.Cells(i, j).Value = dadosArray(i, j)
        Next j
    Next i
    
    ' Salvar o novo arquivo com o nome aleatório
    novoWb.SaveAs Filename:=caminhoArquivo
    novoWb.Close SaveChanges:=False
    
    MsgBox "Dados salvos com sucesso no arquivo: " & nomeArquivo
End Sub