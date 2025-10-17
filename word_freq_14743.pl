#!/usr/bin/perl
use strict;
use warnings;

# Check if filename is provided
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

# Open and read the file
open(my $fh, '<', $filename) or die "Cannot open file '$filename': $!";

my %word_count;

while (my $line = <$fh>) {
    chomp $line;
    # Convert to lowercase and extract words (alphanumeric characters and apostrophes within words)
    $line = lc($line);
    my @words = $line =~ /\b[\w']+\b/g;
    
    foreach my $word (@words) {
        $word_count{$word}++;
    }
}

close($fh);

# Sort by frequency (descending) and then alphabetically
my @sorted_words = sort {
    $word_count{$b} <=> $word_count{$a} || $a cmp $b
} keys %word_count;

print "Word frequency count for '$filename':\n";
print "-----------------------------------\n";

foreach my $word (@sorted_words) {
    printf "%-15s : %d\n", $word, $word_count{$word};
}