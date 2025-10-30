#!/usr/bin/perl
use strict;
use warnings;
use File::Temp qw(tempfile);

# Sample text - in a real scenario, you might read from a file or stdin
my $text = "The quick brown fox jumps over the lazy dog. The dog was really lazy and the fox was quite quick.";

# Create a hash to store word counts
my %word_count;

# Split the text into words and count them
foreach my $word (split /\s+/, $text) {
    # Remove punctuation and convert to lowercase for consistent counting
    $word =~ s/[^\w]//g;  # Remove non-word characters
    next unless $word;     # Skip empty strings
    
    $word = lc($word);    # Convert to lowercase
    $word_count{$word}++;
}

# Create a temporary file with a random name
my ($fh, $filename) = tempfile(DIR => '/workspace', SUFFIX => '.txt', UNLINK => 0);
print "Results saved to: $filename\n";

# Write the word counts to the file
foreach my $word (sort keys %word_count) {
    print $fh "$word: $word_count{$word}\n";
}

close($fh);

print "Word counting completed. Results saved to $filename\n";

# Print results to console as well
print "\nWord counts:\n";
foreach my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}