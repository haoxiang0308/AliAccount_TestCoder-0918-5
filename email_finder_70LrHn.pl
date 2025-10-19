use strict; use warnings; my $text = "Contact us at support@example.com or sales@company.org for more info."; my @emails = $text =~ /[\w\.\-]+@[\w\.\-]+\.\w+/g; print "Found emails: @emails\n";
