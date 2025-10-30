#!/usr/bin/perl
# 错误统计结果
# 生成时间: Thu Oct 30 05:45:48 2025

my $log_file = '/workspace/sample.log';
my $error_count = 5;
my $warning_count = 2;
my $critical_count = 2;

# 详细错误行:
my @error_lines = (
    "2023-10-01 10:05:23 ERROR Database connection failed",
    "2023-10-01 10:12:33 ERROR Failed to process request",
    "2023-10-01 10:15:47 CRITICAL Server overload",
    "2023-10-01 10:20:05 FATAL System shutdown",
    "2023-10-01 10:22:18 ERROR Exception in module",
);

# 打印统计信息
print "日志文件: $log_file\n";
print "错误总数: $error_count\n";
print "警告总数: $warning_count\n";
print "严重错误数: $critical_count\n";
print "\n错误详情:\n";
foreach my $line (@\error_lines) {
    print "  $line\n";
}
