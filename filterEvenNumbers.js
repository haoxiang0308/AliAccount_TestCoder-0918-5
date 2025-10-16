/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} [directory="./"] - 保存文件的目录，默认为当前目录
 * @returns {Promise<string>} 返回保存文件的路径
 */
async function filterEvenNumbersAndSave(array, directory = "./") {
  // 过滤偶数
  const evenNumbers = array.filter(num => num % 2 === 0);
  
  // 生成随机文件名
  const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
  const filePath = `${directory}/${randomFileName}`;
  
  // 将偶数数组转换为JSON字符串
  const dataToSave = JSON.stringify(evenNumbers, null, 2);
  
  // 使用Node.js的fs模块写入文件
  const fs = require('fs').promises;
  
  try {
    await fs.writeFile(filePath, dataToSave);
    console.log(`偶数已保存到文件: ${filePath}`);
    return filePath;
  } catch (error) {
    console.error('保存文件时出错:', error);
    throw error;
  }
}

// 示例用法
async function example() {
  const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
  try {
    const savedFilePath = await filterEvenNumbersAndSave(numbers);
    console.log('文件已保存至:', savedFilePath);
  } catch (error) {
    console.error('执行过程中出现错误:', error);
  }
}

// 如果直接运行此文件，则执行示例
if (require.main === module) {
  example();
}

module.exports = { filterEvenNumbersAndSave };