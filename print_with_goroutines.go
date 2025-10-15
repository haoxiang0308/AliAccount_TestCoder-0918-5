package main

import (
	"fmt"
	"sync"
)

func main() {
	var wg sync.WaitGroup

	// 打印数字1到10的函数
	printNumber := func(i int) {
		defer wg.Done()
		fmt.Println(i)
	}

	// 启动10个协程，每个协程打印一个数字
	for i := 1; i <= 10; i++ {
		wg.Add(1)
		go printNumber(i)
	}

	// 等待所有协程完成
	wg.Wait()
}