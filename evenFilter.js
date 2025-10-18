/**
 * 过滤数组中的偶数并保存到随机命名的文件中
 * @param {number[]} array - 输入的数字数组
 * @param {string} [directory="./"] - 保存文件的目录路径，默认为当前目录
 * @returns {Promise<string>} 返回一个Promise，解析为生成的文件名
 */
async function filterEvenNumbersAndSave(array, directory = "./") {
    // 验证输入参数
    if (!Array.isArray(array)) {
        throw new Error("第一个参数必须是数组");
    }

    // 过滤出偶数
    const evenNumbers = array.filter(num => typeof num === 'number' && num % 2 === 0);

    // 生成随机文件名
    const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;

    // 构建完整路径
    const filePath = directory ? `${directory}/${randomFileName}` : randomFileName;

    // 将结果转换为JSON字符串
    const jsonData = JSON.stringify(evenNumbers, null, 2);

    // 使用Node.js的fs模块异步写入文件
    const fs = require('fs').promises;
    
    try {
        await fs.writeFile(filePath, jsonData, 'utf8');
        console.log(`偶数已过滤并保存到文件: ${filePath}`);
        console.log(`过滤出的偶数:`, evenNumbers);
        console.log(`共 ${evenNumbers.length} 个偶数`);
        
        return randomFileName;
    } catch (error) {
        console.error('写入文件时出错:', error);
        throw error;
    }
}

/**
 * 同步版本的函数
 * @param {number[]} array - 输入的数字数组
 * @param {string} [directory="./"] - 保存文件的目录路径，默认为当前目录
 * @returns {string} 返回生成的文件名
 */
function filterEvenNumbersAndSaveSync(array, directory = "./") {
    // 验证输入参数
    if (!Array.isArray(array)) {
        throw new Error("第一个参数必须是数组");
    }

    // 过滤出偶数
    const evenNumbers = array.filter(num => typeof num === 'number' && num % 2 === 0);

    // 生成随机文件名
    const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 10000)}.json`;

    // 构建完整路径
    const filePath = directory ? `${directory}/${randomFileName}` : randomFileName;

    // 将结果转换为JSON字符串
    const jsonData = JSON.stringify(evenNumbers, null, 2);

    // 使用Node.js的fs模块同步写入文件
    const fs = require('fs');
    
    try {
        fs.writeFileSync(filePath, jsonData, 'utf8');
        console.log(`偶数已过滤并保存到文件: ${filePath}`);
        console.log(`过滤出的偶数:`, evenNumbers);
        console.log(`共 ${evenNumbers.length} 个偶数`);
        
        return randomFileName;
    } catch (error) {
        console.error('写入文件时出错:', error);
        throw error;
    }
}

// 示例用法
async function example() {
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20];
    
    console.log("=== 异步版本测试 ===");
    try {
        const savedFileName = await filterEvenNumbersAndSave(testArray);
        console.log(`文件已保存: ${savedFileName}`);
    } catch (error) {
        console.error("异步操作出错:", error);
    }
    
    console.log("\n=== 同步版本测试 ===");
    try {
        const savedFileNameSync = filterEvenNumbersAndSaveSync(testArray, "./");
        console.log(`文件已保存: ${savedFileNameSync}`);
    } catch (error) {
        console.error("同步操作出错:", error);
    }
    
    // 测试包含非数字元素的数组
    console.log("\n=== 包含非数字元素的数组测试 ===");
    const mixedArray = [1, 2, 'hello', 4, null, 6, undefined, 8, true, 10];
    try {
        const savedFileNameMixed = filterEvenNumbersAndSaveSync(mixedArray);
        console.log(`文件已保存: ${savedFileNameMixed}`);
    } catch (error) {
        console.error("操作出错:", error);
    }
}

// 只在直接运行此文件时执行示例
if (require.main === module) {
    example();
}

module.exports = { 
    filterEvenNumbersAndSave, 
    filterEvenNumbersAndSaveSync 
};