#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 统计错误的日志解析脚本
sub parse_log_and_count_errors {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    if (!-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在!\n";
        return;
    }
    
    # 打开日志文件进行读取
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my $error_count = 0;
    my $warning_count = 0;
    my $info_count = 0;
    my @error_lines = ();
    
    # 逐行读取日志文件
    while (my $line = <$fh>) {
        chomp $line;
        
        # 统计不同类型的日志条目
        if ($line =~ /ERROR|error|Error/) {
            $error_count++;
            push @error_lines, $line;
        } elsif ($line =~ /WARNING|warning|Warning/) {
            $warning_count++;
        } elsif ($line =~ /INFO|info|Info/) {
            $info_count++;
        }
    }
    
    close($fh);
    
    # 生成随机文件名用于输出结果
    my $random_name = generate_random_filename();
    
    # 将结果写入随机命名的.pl文件
    open(my $out_fh, '>', $random_name) or die "无法创建输出文件 '$random_name': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# 日志分析结果\n";
    print $out_fh "# 源日志文件: $log_file\n\n";
    print $out_fh "my \$error_count = $error_count;\n";
    print $out_fh "my \$warning_count = $warning_count;\n";
    print $out_fh "my \$info_count = $info_count;\n\n";
    print $out_fh "# 错误详情\n";
    print $out_fh "my \@error_lines = (\n";
    
    foreach my $error_line (@error_lines) {
        # 转义引号和反斜杠，以便在Perl字符串中使用
        $error_line =~ s/\\/\\\\/g;
        $error_line =~ s/"/\\"/g;
        print $out_fh "    \"$error_line\",\n";
    }
    
    print $out_fh ");\n\n";
    print $out_fh "print \"日志分析结果:\\n\";\n";
    print $out_fh "print \"错误数量: \$error_count\\n\";\n";
    print $out_fh "print \"警告数量: \$warning_count\\n\";\n";
    print $out_fh "print \"信息数量: \$info_count\\n\";\n";
    print $out_fh "print \"详细错误:\\n\";\n";
    print $out_fh "foreach my \$line (\@error_lines) { print \"  \$line\\n\"; }\n";
    
    close($out_fh);
    
    print "日志分析完成！\n";
    print "错误数量: $error_count\n";
    print "警告数量: $warning_count\n";
    print "信息数量: $info_count\n";
    print "结果已保存到: $random_name\n";
}

# 生成随机文件名的辅助函数
sub generate_random_filename {
    my $chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
    my $random_string = "";
    
    for (1..8) {
        $random_string .= substr($chars, int(rand(length($chars))), 1);
    }
    
    return $random_string . ".pl";
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    print "示例: $0 /path/to/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
parse_log_and_count_errors($log_file);