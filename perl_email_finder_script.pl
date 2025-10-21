#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Please contact our team at admin\@test.com or info\@example.org. You can also reach out to support\@helpdesk.co.uk for assistance.";

# Regular expression to find email addresses
# This regex looks for sequences of word characters, dots, or hyphens followed by @,
# then more word characters, dots, or hyphens, and finally a dot followed by word characters
my @emails = $text =~ /[\w\.\-]+\@[\w\.\-]+\.\w+/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print " - $email\n";
}

# Optionally, save the emails to a file
my $output_file = "found_emails_" . time() . ".txt";
open(my $fh, '>', $output_file) or die "Could not open file '$output_file' $!";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close($fh);
print "\nEmail addresses saved to: $output_file\n";