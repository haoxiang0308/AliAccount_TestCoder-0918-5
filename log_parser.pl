#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 日志解析脚本 - 统计错误次数
sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    if (!-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        return;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    # 逐行读取日志文件
    while (my $line = <$fh>) {
        chomp $line;
        
        # 查找包含错误关键词的行（例如: ERROR, FATAL, EXCEPTION）
        if ($line =~ /ERROR|FATAL|EXCEPTION|error/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    # 输出结果
    print "日志文件: $log_file\n";
    print "错误总数: $error_count\n";
    
    if (@error_lines) {
        print "\n错误详情:\n";
        for my $i (0..$#error_lines) {
            print (($i+1) . ". $error_lines[$i]\n");
        }
    }
    
    return $error_count;
}

# 生成随机文件名
sub generate_random_filename {
    my $prefix = shift || "result";
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    
    for (1..10) {
        $random_string .= $chars[rand @chars];
    }
    
    return "${prefix}_${random_string}.pl";
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <log_file> [输出文件名]\n";
    print "示例: $0 /path/to/logfile.txt\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || generate_random_filename("log_analysis");

# 解析日志文件
my $errors = parse_log_file($log_file);

# 创建结果脚本文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

my $result_content = << 'EOF';
#!/usr/bin/perl
# 日志分析结果
# 原始日志文件: LOG_FILE_PLACEHOLDER
# 错误总数: ERROR_COUNT_PLACEHOLDER
# 分析时间: CURRENT_TIME_PLACEHOLDER

# 这是一个包含日志分析结果的脚本
sub get_error_count {
    return ERROR_COUNT_PLACEHOLDER;
}

# 可以在这里添加更多分析功能
print "日志分析完成，共发现 ERROR_COUNT_PLACEHOLDER 个错误\n";
EOF

# 替换占位符
my $current_time = localtime();
$result_content =~ s/LOG_FILE_PLACEHOLDER/$log_file/g;
$result_content =~ s/ERROR_COUNT_PLACEHOLDER/$errors/g;
$result_content =~ s/CURRENT_TIME_PLACEHOLDER/$current_time/g;

print $out_fh $result_content;
close($out_fh);

print "\n分析结果已保存到: $output_file\n";
print "脚本包含错误计数和其他分析功能\n";