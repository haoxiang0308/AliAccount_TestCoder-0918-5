#!/usr/bin/env groovy

// Ejemplo de cadenas interpoladas en Groovy
def name = "Juan"
def age = 30
def city = "Madrid"

// Interpolación de cadenas con comillas dobles
def message1 = "Hola, mi nombre es ${name} y tengo ${age} años."
def message2 = "Vivo en ${city} y me encanta programar en Groovy."

// Interpolación de expresiones
def calculation = "El doble de mi edad es ${age * 2}."
def greeting = "¡Bienvenido ${name.toUpperCase()}!"

// Array y acceso en interpolación
def hobbies = ["leer", "programar", "viajar"]
def hobbyMessage = "Mis hobbies son: ${hobbies.join(', ')}"

// Imprimir mensajes
println message1
println message2
println calculation
println greeting
println hobbyMessage

// Ejemplo más complejo con closures
def price = 100
def tax = 0.19
def total = "El precio total con impuestos es ${price + (price * tax)} euros."

println total

// Interpolación en cadenas multilínea
def multiline = """
Datos personales:
Nombre: ${name}
Edad: ${age}
Ciudad: ${city}
Hobbies: ${hobbies.join(', ')}
Precio total: ${total}
"""

println multiline