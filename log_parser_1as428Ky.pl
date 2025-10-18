#!/usr/bin/perl
use strict;
use warnings;

# 检查命令行参数
if (@ARGV != 1) {
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在!\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

# 逐行读取日志文件
while (my $line = <$fh>) {
    chomp $line;
    
    # 查找包含错误的行（这里匹配常见的错误关键词）
    if ($line =~ /error|Error|ERROR|exception|Exception|EXCEPTION|fail|Fail|FAIL/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 输出统计结果
print "日志文件: $log_file\n";
print "错误总数: $error_count\n";
print "\n错误详情:\n";
print "-" x 50 . "\n";

for my $error_line (@error_lines) {
    print "$error_line\n";
}

print "-" x 50 . "\n";
print "错误分析完成。\n";
