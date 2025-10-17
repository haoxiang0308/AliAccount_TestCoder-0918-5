const { filterEvenNumbersAndSave } = require('./evenFilter');

// 示例使用
const testArray1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const testArray2 = [11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22];
const testArray3 = [5, 15, 25, 35, 40, 50, 60];

console.log('测试数组1:', testArray1);
const file1 = filterEvenNumbersAndSave(testArray1);
console.log('保存到文件:', file1);
console.log('');

console.log('测试数组2:', testArray2);
const file2 = filterEvenNumbersAndSave(testArray2);
console.log('保存到文件:', file2);
console.log('');

console.log('测试数组3:', testArray3);
const file3 = filterEvenNumbersAndSave(testArray3);
console.log('保存到文件:', file3);