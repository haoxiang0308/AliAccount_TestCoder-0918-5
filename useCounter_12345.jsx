import { useState } from 'react';

/**
 * 自定义Hook: useCounter
 * 用于管理计数器状态
 * @param {number} initialValue - 初始值，默认为0
 * @returns {object} 包含计数器值和操作函数的对象
 */
function useCounter(initialValue = 0) {
  const [count, setCount] = useState(initialValue);

  const increment = () => {
    setCount(prevCount => prevCount + 1);
  };

  const decrement = () => {
    setCount(prevCount => prevCount - 1);
  };

  const reset = () => {
    setCount(initialValue);
  };

  const update = (newValue) => {
    setCount(newValue);
  };

  return {
    count,
    increment,
    decrement,
    reset,
    update
  };
}

export default useCounter;