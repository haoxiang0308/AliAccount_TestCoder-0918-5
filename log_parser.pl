#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return "log_parser_$random_string.pl";
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        print "Error: Log file '$log_file' does not exist.\n";
        return;
    }
    
    my %error_counts = ();
    my $total_lines = 0;
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        $total_lines++;
        
        # Look for common error patterns
        if ($line =~ /(ERROR|FATAL|CRITICAL)/i) {
            # Extract the specific error type
            if ($line =~ /(ERROR|FATAL|CRITICAL)[\s:]*([^\n]+)/i) {
                my $error_type = uc($1);
                $error_counts{$error_type}++;
            }
        }
    }
    
    close($fh);
    
    # Print the results
    print "Log file analysis results for: $log_file\n";
    print "=" x 50 . "\n";
    print "Total lines processed: $total_lines\n";
    print "Error counts:\n";
    
    if (%error_counts) {
        for my $error_type (sort keys %error_counts) {
            print "$error_type: $error_counts{$error_type}\n";
        }
    } else {
        print "No errors found.\n";
    }
    
    return \%error_counts;
}

# Main execution
print "Log File Parser\n";
print "This script will parse a log file and count different types of errors.\n\n";

# Get log file path from command line argument or prompt user
my $log_file;
if (@ARGV) {
    $log_file = $ARGV[0];
} else {
    print "Enter the path to the log file: ";
    $log_file = <STDIN>;
    chomp $log_file;
}

# Parse the log file
my $results = parse_log_file($log_file);

# Generate a random filename for the script
my $random_filename = generate_random_filename();

# Save this script with the random name
my $script_content = <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return "log_parser_$random_string.pl";
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        print "Error: Log file '$log_file' does not exist.\n";
        return;
    }
    
    my %error_counts = ();
    my $total_lines = 0;
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        $total_lines++;
        
        # Look for common error patterns
        if ($line =~ /(ERROR|FATAL|CRITICAL)/i) {
            # Extract the specific error type
            if ($line =~ /(ERROR|FATAL|CRITICAL)[\s:]*([^\n]+)/i) {
                my $error_type = uc($1);
                $error_counts{$error_type}++;
            }
        }
    }
    
    close($fh);
    
    # Print the results
    print "Log file analysis results for: $log_file\n";
    print "=" x 50 . "\n";
    print "Total lines processed: $total_lines\n";
    print "Error counts:\n";
    
    if (%error_counts) {
        for my $error_type (sort keys %error_counts) {
            print "$error_type: $error_counts{$error_type}\n";
        }
    } else {
        print "No errors found.\n";
    }
    
    return \%error_counts;
}

# Main execution
print "Log File Parser\n";
print "This script will parse a log file and count different types of errors.\n\n";

# Get log file path from command line argument or prompt user
my $log_file;
if (@ARGV) {
    $log_file = $ARGV[0];
} else {
    print "Enter the path to the log file: ";
    $log_file = <STDIN>;
    chomp $log_file;
}

# Parse the log file
my $results = parse_log_file($log_file);
EOF

# Write the script to the random filename
open(my $out_fh, '>', $random_filename) or die "Could not create file '$random_filename': $!";
print $out_fh $script_content;
close($out_fh);

print "\nA copy of this script has been saved as '$random_filename'.\n";