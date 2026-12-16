#!/usr/bin/env perl

use strict;
use warnings;

package Example;

use base qw(Plack::Component::Tags::HTML);

use Tags::HTML::HelloWorld;

sub _cleanup {
        my ($self, $env) = @_;

        $self->{'_tags_hello'}->cleanup;

        return;
}

sub _css {
        my ($self, $env) = @_;

        $self->{'_tags_hello'}->process_css;

        return;
}

sub _prepare_app {
        my $self = shift;

        $self->SUPER::_prepare_app();

        my %p = (
                'css' => $self->{'css'},
                'tags' => $self->{'tags'},
        );
        $self->{'_tags_hello'} = Tags::HTML::HelloWorld->new(%p);

        return;
}

sub _process_actions {
        my ($self, $env) = @_;

        # Init.
        $self->{'_tags_hello'}->init('Hello world!');

        return;
}

sub _tags_middle {
        my ($self, $env) = @_;

        $self->{'_tags_hello'}->process;

        return;
}

package main;

use CSS::Struct::Output::Indent;
use Plack::Runner;
use Tags::Output::Indent;

my $css = CSS::Struct::Output::Indent->new;
my $tags = Tags::Output::Indent->new(
        'xml' => 1,
        'preserved' => ['style'],
);
my $app = Example->new(
        'css' => $css,
        'tags' => $tags,
)->to_app;
Plack::Runner->new->run($app);

# Output screenshot is in images/ directory.