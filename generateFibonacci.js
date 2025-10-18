const { v4: uuidv4 } = require('uuid');

function generateFibonacci(n) {
    if (n <= 0) return [];
    if (n === 1) return [0];
    if (n === 2) return [0, 1];

    const sequence = [0, 1];
    for (let i = 2; i < n; i++) {
        sequence[i] = sequence[i - 1] + sequence[i - 2];
    }
    return sequence;
}

// Generate a random filename with UUID
const randomFileName = `fibonacci_${uuidv4()}.js`;

// Write the function to the randomly named file
const fs = require('fs');

const fileContent = `// Fibonacci sequence function
function fibonacciSequence(n) {
    if (n <= 0) return [];
    if (n === 1) return [0];
    if (n === 2) return [0, 1];

    const sequence = [0, 1];
    for (let i = 2; i < n; i++) {
        sequence[i] = sequence[i - 1] + sequence[i - 2];
    }
    return sequence;
}

// Example usage:
// console.log(fibonacciSequence(10)); // [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]

module.exports = fibonacciSequence;
`;

fs.writeFileSync(randomFileName, fileContent);

console.log(`Fibonacci function saved to ${randomFileName}`);
console.log(`First 10 terms of Fibonacci sequence: ${generateFibonacci(10)}`);