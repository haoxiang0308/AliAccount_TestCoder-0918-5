const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers.js');

// 测试不同的数组
console.log('测试1: 混合数组');
const array1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
filterAndSaveEvenNumbers(array1, './');

console.log('\n测试2: 包含负数的数组');
const array2 = [-4, -3, -2, -1, 0, 1, 2, 3, 4];
filterAndSaveEvenNumbers(array2, './');

console.log('\n测试3: 全是奇数的数组');
const array3 = [1, 3, 5, 7, 9];
filterAndSaveEvenNumbers(array3, './');

console.log('\n测试4: 全是偶数的数组');
const array4 = [2, 4, 6, 8, 10];
filterAndSaveEvenNumbers(array4, './');