/**
 * Generates the Fibonacci sequence up to n terms
 * @param {number} n - The number of terms to generate
 * @returns {number[]} - Array containing the Fibonacci sequence
 */
function fibonacciSequence(n) {
    if (n <= 0) {
        return [];
    } else if (n === 1) {
        return [0];
    } else if (n === 2) {
        return [0, 1];
    }
    
    const sequence = [0, 1];
    
    for (let i = 2; i < n; i++) {
        const nextTerm = sequence[i - 1] + sequence[i - 2];
        sequence.push(nextTerm);
    }
    
    return sequence;
}

/**
 * Prints the Fibonacci sequence up to n terms
 * @param {number} n - The number of terms to print
 */
function printFibonacci(n) {
    const sequence = fibonacciSequence(n);
    console.log(`Fibonacci sequence up to ${n} terms:`, sequence.join(', '));
    return sequence;
}

// Example usage:
// printFibonacci(10); // Outputs: Fibonacci sequence up to 10 terms: 0, 1, 1, 2, 3, 5, 8, 13, 21, 34

// Export functions for use in other files
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { fibonacciSequence, printFibonacci };
}