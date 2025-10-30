// Function to filter even numbers from an array and save to a random named file
function filterEvenNumbersAndSave(arr) {
    // Filter even numbers from the array
    const evenNumbers = arr.filter(num => num % 2 === 0);
    
    // Generate a random filename
    const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
    
    // Convert the array to JSON string
    const jsonString = JSON.stringify(evenNumbers);
    
    // Write the JSON string to the file
    const fs = require('fs');
    fs.writeFileSync(randomFileName, jsonString);
    
    console.log(`Even numbers [${evenNumbers}] saved to file: ${randomFileName}`);
    
    return randomFileName;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
filterEvenNumbersAndSave(numbers);