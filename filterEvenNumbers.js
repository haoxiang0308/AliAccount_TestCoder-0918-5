// JavaScript函数：过滤数组中的偶数并保存到随机命名的文件中
const fs = require('fs');
const path = require('path');

function filterEvenNumbersAndSave(inputArray) {
    // 过滤出偶数
    const evenNumbers = inputArray.filter(num => num % 2 === 0);
    
    // 生成随机文件名
    const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
    const filePath = path.join(__dirname, randomFileName);
    
    // 将偶数数组保存到文件
    fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
    
    console.log(`偶数已过滤并保存到文件: ${filePath}`);
    console.log(`过滤出的偶数:`, evenNumbers);
    
    return {
        evenNumbers: evenNumbers,
        fileName: randomFileName,
        filePath: filePath
    };
}

// 示例用法
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const result = filterEvenNumbersAndSave(numbers);

module.exports = { filterEvenNumbersAndSave };