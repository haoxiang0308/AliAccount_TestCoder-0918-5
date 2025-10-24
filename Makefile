# 编译目标
compile:
	@echo "编译项目..."
	# 这里可以添加实际的编译命令，例如：
	# gcc -o myprogram main.c

# 清理目标
clean:
	@echo "清理项目..."
	# 这里可以添加实际的清理命令，例如：
	# rm -f myprogram *.o

# 帮助信息
help:
	@echo "可用目标："
	@echo "  compile - 编译项目"
	@echo "  clean   - 清理编译产物"
	@echo "  help    - 显示此帮助信息"

.PHONY: compile clean help