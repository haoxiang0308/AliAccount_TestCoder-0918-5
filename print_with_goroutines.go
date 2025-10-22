package main

import (
	"fmt"
	"time"
)

func printNumber(num int) {
	fmt.Println(num)
}

func main() {
	// 使用通道同步，确保所有goroutine完成
	done := make(chan bool, 10)
	
	for i := 1; i <= 10; i++ {
		go func(n int) {
			printNumber(n)
			done <- true
		}(i)
	}
	
	// 等待所有goroutine完成
	for i := 0; i < 10; i++ {
		<-done
	}
	
	// 短暂延迟以确保所有输出完成
	time.Sleep(100 * time.Millisecond)
}