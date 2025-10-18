#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my $chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    my $random_name = '';
    
    for (1..$length) {
        $random_name .= substr($chars, rand(length($chars)), 1);
    }
    
    return "error_stats_$random_name.pl";
}

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path> [output_file_path]\n";
    print "If output file is not specified, a random name will be generated.\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || generate_random_filename();

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open log file for reading
open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";

# Initialize error counter
my %error_counts = (
    'ERROR' => 0,
    'FATAL' => 0,
    'WARNING' => 0,
    'CRITICAL' => 0
);

my $total_errors = 0;

# Read log file line by line
while (my $line = <$fh>) {
    chomp $line;
    
    # Look for different error types in the line
    if ($line =~ /\b(ERROR|FATAL|WARNING|CRITICAL)\b/i) {
        my $error_type = uc($1);
        $error_counts{$error_type}++;
        $total_errors++;
    }
}

close($fh);

# Prepare the output content
my $output_content = "#!/usr/bin/perl\n";
$output_content .= "# Error statistics generated from log file: $log_file\n";
$output_content .= "# Generated on: " . localtime() . "\n\n";
$output_content .= "# Error counts:\n";

foreach my $error_type (sort keys %error_counts) {
    $output_content .= "# $error_type: $error_counts{$error_type}\n";
}

$output_content .= "# Total errors: $total_errors\n\n";
$output_content .= "# Data structure with error counts:\n";
$output_content .= "my \%error_stats = (\n";
foreach my $error_type (sort keys %error_counts) {
    $output_content .= "    '$error_type' => $error_counts{$error_type},\n";
}
$output_content .= ");\n\n";
$output_content .= "# Total errors: $total_errors\n";
$output_content .= "\n1; # Return true for module loading\n";

# Write to output file
open(my $out_fh, '>', $output_file) or die "Cannot create output file '$output_file': $!";
print $out_fh $output_content;
close($out_fh);

print "Error statistics have been saved to '$output_file'\n";
print "Total errors found: $total_errors\n";
print "Breakdown:\n";
foreach my $error_type (sort keys %error_counts) {
    print "  $error_type: $error_counts{$error_type}\n";
}