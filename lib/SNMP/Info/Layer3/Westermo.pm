# SNMP::Info::Layer3::Westermo - SNMP interface to Westermo WeOS devices
#
# Copyright (c) 2026 by SNMP::Info Developers.
#
# Redistribution and use in source and binary forms, with or without
# modification, are permitted provided that the following conditions are met:
#
#     * Redistributions of source code must retain the above copyright notice,
#       this list of conditions and the following disclaimer.
#     * Redistributions in binary form must reproduce the above copyright
#       notice, this list of conditions and the following disclaimer in the
#       documentation and/or other materials provided with the distribution.
#     * Neither the name of the University of California, Santa Cruz nor the
#       names of its contributors may be used to endorse or promote products
#       derived from this software without specific prior written permission.
#
# THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
# AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
# IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
# ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT OWNER OR CONTRIBUTORS BE
# LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
# CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
# SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
# INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
# CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
# ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
# POSSIBILITY OF SUCH DAMAGE.

package SNMP::Info::Layer3::Westermo;

use strict;
use warnings;
use Exporter;
use SNMP::Info::Layer3;

@SNMP::Info::Layer3::Westermo::ISA       = qw/SNMP::Info::Layer3 Exporter/;
@SNMP::Info::Layer3::Westermo::EXPORT_OK = qw//;

our ( $VERSION, %FUNCS, %GLOBALS, %MIBS, %MUNGE );

$VERSION = '3.986001';

%MIBS    = (%SNMP::Info::Layer3::MIBS);
%GLOBALS = (%SNMP::Info::Layer3::GLOBALS);
%FUNCS   = (%SNMP::Info::Layer3::FUNCS);
%MUNGE   = (%SNMP::Info::Layer3::MUNGE);

sub vendor { return 'westermo'; }

sub os { return 'weos'; }

1;
__END__

=head1 NAME

SNMP::Info::Layer3::Westermo - SNMP Interface to Westermo WeOS devices

=head1 AUTHOR

SNMP::Info Developers

=head1 SYNOPSIS

 my $westermo = SNMP::Info->new(
     AutoSpecify => 1,
     DestHost    => 'myswitch',
     Community   => 'public',
     Version     => 2,
 ) or die "Can't connect to DestHost.\n";

 my $class = $westermo->class();

=head1 DESCRIPTION

Subclass for Westermo Lynx, Wolverine and RedFox Industrial devices that
report the Westermo enterprise root C<.1.3.6.1.4.1.16177> as C<sysObjectID>
and identify the primary WeOS firmware version in C<sysDescr>.

=head2 Inherited Classes

=over

=item SNMP::Info::Layer3

=back

=head2 Required MIBs

None.

=head2 Inherited MIBs

See L<SNMP::Info::Layer3/"Required MIBs">.

=head1 GLOBALS

=head2 Overrides

=over

=item $westermo->vendor()

Returns C<'westermo'>.

=item $westermo->os()

Returns C<'weos'>.

=back

=head2 Global Methods imported from SNMP::Info::Layer3

See L<SNMP::Info::Layer3/"GLOBALS">.

=head1 TABLE METHODS

=head2 Table Methods imported from SNMP::Info::Layer3

See L<SNMP::Info::Layer3/"TABLE METHODS">.

=cut
