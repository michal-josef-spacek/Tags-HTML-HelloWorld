use strict;
use warnings;

use Tags::HTML::HelloWorld;
use Tags::Output::Structure;
use Test::More 'tests' => 2;
use Test::NoWarnings;

# Test.
my $tags = Tags::Output::Structure->new;
my $obj = Tags::HTML::HelloWorld->new(
	'tags' => $tags,
);
my $ret = $obj->prepare;
is($ret, undef, 'Right prepare (do nothing).');
