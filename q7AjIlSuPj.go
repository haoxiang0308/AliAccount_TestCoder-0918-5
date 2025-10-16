package main

import (
	"fmt"
	"time"
)

func printNumber(num int) {
	fmt.Println(num)
}

func main() {
	// 启动10个协程来打印数字1到10
	for i := 1; i <= 10; i++ {
		go printNumber(i)
	}
	
	// 给协程一些时间来完成执行
	time.Sleep(100 * time.Millisecond)
}