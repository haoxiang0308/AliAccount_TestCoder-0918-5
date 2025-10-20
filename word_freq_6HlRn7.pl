#!/usr/bin/perl
use strict;
use warnings;

# Check if filename is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Open file for reading
open(my $fh, '<', $filename) or die "Cannot open file '$filename': $!";

# Hash to store word frequencies
my %word_freq = ();

# Read file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and extract words (alphanumeric characters and apostrophes within words)
    $line = lc($line);
    while ($line =~ /(\w+(?:'\w+)?)/g) {
        $word_freq{$1}++;
    }
}

close($fh);

# Sort words by frequency (descending) and then alphabetically
my @sorted_words = sort {
    $word_freq{$b} <=> $word_freq{$a} || $a cmp $b
} keys %word_freq;

# Print the results
print "Word frequencies in '$filename':\n";
print "-----------------------------\n";
foreach my $word (@sorted_words) {
    printf "%-20s : %d\n", $word, $word_freq{$word};
}

print "\nTotal unique words: " . scalar(@sorted_words) . "\n";
print "Total words: " . sum(values %word_freq) . "\n";

# Function to calculate sum
sub sum {
    my $sum = 0;
    $sum += $_ for @_;
    return $sum;
}