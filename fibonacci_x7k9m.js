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

// Example usage
const n = 10;
const fibSequence = fibonacciSequence(n);
console.log(`Fibonacci sequence up to ${n} terms:`, fibSequence);

// Export the function for use in other modules (if using Node.js)
if (typeof module !== 'undefined' && module.exports) {
    module.exports = fibonacciSequence;
}