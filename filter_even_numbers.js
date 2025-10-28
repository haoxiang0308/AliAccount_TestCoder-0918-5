/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 要过滤的数字数组
 * @param {string} [directory='./'] - 保存文件的目录路径
 * @returns {string} 返回生成的文件名
 */
function filterEvenNumbersToFile(array, directory = './') {
    // 验证输入参数
    if (!Array.isArray(array)) {
        throw new Error('第一个参数必须是数组');
    }

    // 过滤偶数
    const evenNumbers = array.filter(num => {
        return typeof num === 'number' && num % 2 === 0;
    });

    // 生成随机文件名
    const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
    const filePath = `${directory}/${randomFileName}`.replace('//', '/');

    // 将偶数数组转换为JSON字符串
    const jsonString = JSON.stringify(evenNumbers, null, 2);

    // 使用Node.js的fs模块写入文件
    const fs = require('fs');
    
    try {
        fs.writeFileSync(filePath, jsonString, 'utf8');
        console.log(`偶数数组已保存到文件: ${filePath}`);
        console.log(`过滤出的偶数:`, evenNumbers);
        return randomFileName;
    } catch (error) {
        console.error('写入文件时出错:', error);
        throw error;
    }
}

// 示例用法
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const savedFileName = filterEvenNumbersToFile(testArray);

// 导出函数以供其他模块使用
module.exports = { filterEvenNumbersToFile };