Attribute VB_Name = "ModuloIVA"
Option Explicit

' Función para calcular el IVA dado un monto y una tasa opcional
' Parámetros:
'   monto - El valor base sobre el cual calcular el IVA
'   tasa - La tasa de IVA (por defecto 0.16 para 16%)
' Retorna: El monto del IVA calculado
Public Function CalcularIVA(monto As Double, Optional tasa As Double = 0.16) As Double
    If monto < 0 Then
        CalcularIVA = 0
        Exit Function
    End If
    
    CalcularIVA = monto * tasa
End Function

' Función para calcular el total incluyendo IVA
' Parámetros:
'   monto - El valor base
'   tasa - La tasa de IVA (por defecto 0.16 para 16%)
' Retorna: El total con IVA incluido
Public Function CalcularTotalConIVA(monto As Double, Optional tasa As Double = 0.16) As Double
    Dim iva As Double
    iva = CalcularIVA(monto, tasa)
    CalcularTotalConIVA = monto + iva
End Function
