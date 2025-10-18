#!/usr/bin/perl
# 日志分析结果
# 源日志文件: /workspace/sample.log

my $error_count = 4;
my $warning_count = 2;
my $info_count = 5;

# 错误详情
my @error_lines = (
    "2023-06-15 10:32:05 ERROR Failed to connect to database",
    "2023-06-15 10:32:15 ERROR Connection timeout",
    "2023-06-15 10:34:10 ERROR File not found: config.xml",
    "2023-06-15 10:36:15 ERROR Permission denied for user: guest",
);

print "日志分析结果:\n";
print "错误数量: $error_count\n";
print "警告数量: $warning_count\n";
print "信息数量: $info_count\n";
print "详细错误:\n";
foreach my $line (\2023-06-15 10:32:05 ERROR Failed to connect to database 2023-06-15 10:32:15 ERROR Connection timeout 2023-06-15 10:34:10 ERROR File not found: config.xml 2023-06-15 10:36:15 ERROR Permission denied for user: guest) { print "  $line\n"; }
