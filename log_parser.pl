#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在!\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

# 初始化计数器
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

# 逐行读取文件
while (my $line = <$fh>) {
    chomp $line;
    
    # 检查错误关键词（不区分大小写）
    if ($line =~ /error|exception|fail|fatal|critical/i) {
        $error_count++;
        push @error_lines, $line;
    }
    
    # 统计警告
    if ($line =~ /warning|warn/i) {
        $warning_count++;
    }
    
    # 统计严重错误
    if ($line =~ /critical|fatal/i) {
        $critical_count++;
    }
}

close($fh);

# 生成随机文件名
my $random_name = "error_stats_" . int(rand(10000)) . "_" . time() . ".pl";

print "解析完成!\n";
print "发现 $error_count 个错误\n";
print "发现 $warning_count 个警告\n";
print "发现 $critical_count 个严重错误\n";

# 创建包含统计信息的输出脚本
open(my $output_fh, '>', $random_name) or die "无法创建输出文件 '$random_name': $!";

print $output_fh "#!/usr/bin/perl\n";
print $output_fh "# 错误统计结果\n";
print $output_fh "# 生成时间: " . localtime() . "\n\n";
print $output_fh "my \$log_file = '$log_file';\n";
print $output_fh "my \$error_count = $error_count;\n";
print $output_fh "my \$warning_count = $warning_count;\n";
print $output_fh "my \$critical_count = $critical_count;\n\n";
print $output_fh "# 详细错误行:\n";
print $output_fh "my \@error_lines = (\n";
foreach my $error_line (@error_lines) {
    # 转义引号和反斜杠
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $output_fh "    \"$error_line\",\n";
}
print $output_fh ");\n\n";
print $output_fh "# 打印统计信息\n";
print $output_fh "print \"日志文件: \$log_file\\n\";\n";
print $output_fh "print \"错误总数: \$error_count\\n\";\n";
print $output_fh "print \"警告总数: \$warning_count\\n\";\n";
print $output_fh "print \"严重错误数: \$critical_count\\n\";\n";
print $output_fh "print \"\\n错误详情:\\n\";\n";
print $output_fh "foreach my \$line (\@error_lines) {\n";
print $output_fh "    print \"  \$line\\n\";\n";
print $output_fh "}\n";

close($output_fh);

print "统计结果已保存到: $random_name\n";