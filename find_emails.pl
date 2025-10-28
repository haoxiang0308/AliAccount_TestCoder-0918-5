#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing emails
my $text = 'Contact us at support@example.com or sales@company.org for more info. Also reach out to admin@test.net';

# Regular expression to find emails
my @emails = $text =~ /[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}