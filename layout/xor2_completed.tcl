select clear

# Drawing helpers
proc xr_rect {layer x1 y1 x2 y2} {
    box [format %.3fum $x1] \
        [format %.3fum $y1] \
        [format %.3fum $x2] \
        [format %.3fum $y2]
    paint $layer
}

proc xr_pad {layer x y r} {
    xr_rect $layer \
        [expr {$x-$r}] [expr {$y-$r}] \
        [expr {$x+$r}] [expr {$y+$r}]
}

proc xr_via3 {x y} {
    xr_pad metal3 $x $y 0.30
    xr_pad metal4 $x $y 0.30
    xr_pad via3 $x $y 0.16
}

proc xr_access {pin x y} {
    if {$pin eq "VDD" || $pin eq "VSS"} {
        xr_pad locali $x $y 0.20
        xr_pad metal1 $x $y 0.25
        xr_pad viali $x $y 0.085
    }

    if {$pin ne "Y"} {
        xr_pad metal1 $x $y 0.25
        xr_pad metal2 $x $y 0.25
        xr_pad via1 $x $y 0.13
    }

    xr_pad metal2 $x $y 0.25
    xr_pad metal3 $x $y 0.30
    xr_pad via2 $x $y 0.14
}

# Clear incorrect parent routing
box -5um -5um 40um 40um
erase *

# Bus coordinates
array set bus {
    A   26.0
    B   27.2
    N   28.4
    U   29.6
    V   30.8
    Y   32.0
    VDD 33.2
    VSS 34.4
}

# Create horizontal Metal3 buses
foreach net {A B N U V Y VDD VSS} {
    set yy $bus($net)
    xr_rect metal3 -1.8 \
        [expr {$yy-0.30}] 32.4 \
        [expr {$yy+0.30}]
}

# Cell pin, net and independent Metal4 track
foreach {cell pin net tx} {
    nand2_0 A   A   2.17
    nand2_0 B   B   6.91
    nand2_0 Y   N   0.34
    nand2_0 VDD VDD 4.00
    nand2_0 VSS VSS 5.20

    nand2_1 A   A   14.90
    nand2_1 B   N   21.90
    nand2_1 Y   U   12.40
    nand2_1 VDD VDD 17.10
    nand2_1 VSS VSS 19.50

    nand2_2 A   B   13.70
    nand2_2 B   N   20.70
    nand2_2 Y   V   11.00
    nand2_2 VDD VDD 15.90
    nand2_2 VSS VSS 18.30

    nand2_3 A   U   26.17
    nand2_3 B   V   30.91
    nand2_3 Y   Y   24.34
    nand2_3 VDD VDD 28.00
    nand2_3 VSS VSS 29.20
} {
    findlabel $cell/$pin
    set coords [box values]

    set x [expr {
        ([lindex $coords 0]+[lindex $coords 2])/2.0
    }]
    set y [expr {
        ([lindex $coords 1]+[lindex $coords 3])/2.0
    }]

    xr_access $pin $x $y

    # Short Metal3 pin access
    xr_rect metal3 \
        [expr {min($x,$tx)-0.30}] \
        [expr {$y-0.30}] \
        [expr {max($x,$tx)+0.30}] \
        [expr {$y+0.30}]

    xr_via3 $tx $y

    # Independent vertical Metal4 track
    xr_rect metal4 \
        [expr {$tx-0.30}] \
        [expr {$y-0.30}] \
        [expr {$tx+0.30}] \
        [expr {$bus($net)+0.30}]

    xr_via3 $tx $bus($net)
}

# Create labels for all nets
foreach net {A B N U V Y VDD VSS} {
    set yy $bus($net)

    box -1.6um \
        [format %.3fum [expr {$yy-0.15}]] \
        -1.2um \
        [format %.3fum [expr {$yy+0.15}]]

    label $net w metal3
}

# Create external ports
foreach {pin idx cls usage} {
    A   1 input  signal
    B   2 input  signal
    Y   3 output signal
    VDD 4 inout  power
    VSS 5 inout  ground
} {
    port $pin make $idx
    port $pin class $cls
    port $pin use $usage
}

select clear
view
drc catchup
drc count total

# Extract for LVS
extract all
ext2spice lvs
ext2spice -o xor2_layout.spice

puts "XOR2 ROUTING FINISHED"