# Test::SNMP::Info::Layer3::Westermo

package Test::SNMP::Info::Layer3::Westermo;

use Test::Class::Most parent => 'My::Test::Class';
use SNMP::Info::Layer3::Westermo;

sub setup : Tests(setup) {
    my $test = shift;
    $test->SUPER::setup;

    # DDW-225 capture in LibreNMS, which has no sysServices sample.
    $test->{info}->cache(
        {   '_description' =>
                'Westermo Wolverine, primary: v4.28.6, backup: v4.28.6, bootloader: v4.11',
            '_id' => '.1.3.6.1.4.1.16177',
        }
    );
}

sub device_type : Tests(8) {
    my $info  = shift->{info};
    my $class = 'SNMP::Info::Layer3::Westermo';

    is( $info->device_type(), $class, 'Wolverine without sysServices' );
    is( $info->device_type(), $class, 'Wolverine on repeated detection' );

    # RedFox Industrial example from the Westermo WeOS 4 management guide.
    $info->{_layers} = 79;
    $info->{_description}
        = 'Westermo RedFox Industrial, primary: v4.4.0, backup: v4.4.0';
    is( $info->device_type(), $class, 'RedFox with layer 3 services' );

    $info->{_id} = '1.3.6.1.4.1.16177';
    is( $info->device_type(), $class, 'Enterprise OID without leading dot' );

    # System walk from the Lynx running WeOS 4 in issue #528.
    $info->{_id} = '.1.3.6.1.4.1.16177';
    $info->{_description}
        = 'Westermo Lynx, primary: v4.32.5, backup: v4.32.2, bootloader: v2017.12.0-8';
    is( $info->device_type(), $class, 'Lynx running WeOS' );

    $info->{_id} = '.1.3.6.1.4.1.161770';
    is( $info->device_type(), 'SNMP::Info::Layer3',
        'Similar enterprise number keeps the generic class' );

    $info->{_id} = '.1.3.6.1.4.1.16177.1.2';
    is( $info->device_type(), 'SNMP::Info::Layer3',
        'Legacy Lynx product branch keeps the generic class' );

    $info->{_id}          = '.1.3.6.1.4.1.16177';
    $info->{_description} = 'Westermo Lynx';
    is( $info->device_type(), 'SNMP::Info::Layer3',
        'Lynx description without primary firmware keeps the generic class' );
}

sub vendor : Tests(1) {
    is( shift->{info}->vendor(), 'westermo', 'Vendor' );
}

sub os : Tests(1) {
    is( shift->{info}->os(), 'weos', 'Operating system' );
}

1;
