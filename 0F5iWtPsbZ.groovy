#!/usr/bin/env groovy

// Define a sample list
def items = ['Groovy', 'Java', 'Python', 'JavaScript', 'Kotlin']

// Iterate over the list and print each item
for (item in items) {
    println item
}

// Alternative approach using each method
println ""
println "Using each method:"
items.each { item ->
    println item
}