select clear

proc mr_rect {layer x1 y1 x2 y2} {
    box [format %.3fum $x1] \
        [format %.3fum $y1] \
        [format %.3fum $x2] \
        [format %.3fum $y2]
    paint $layer
}

proc mr_pad {layer x y r} {
    mr_rect $layer \
        [expr {$x-$r}] [expr {$y-$r}] \
        [expr {$x+$r}] [expr {$y+$r}]
}

proc mr_via3 {x y} {
    mr_pad metal3 $x $y 0.30
    mr_pad metal4 $x $y 0.30
    mr_pad via3 $x $y 0.16
}

proc mr_access {pin x y} {
    if {$pin eq "VDD" || $pin eq "VSS"} {
        mr_pad locali $x $y 0.20
        mr_pad metal1 $x $y 0.25
        mr_pad viali $x $y 0.085
    }

    if {$pin ne "Y"} {
        mr_pad metal1 $x $y 0.25
        mr_pad metal2 $x $y 0.25
        mr_pad via1 $x $y 0.13
    }

    mr_pad metal2 $x $y 0.25
    mr_pad metal3 $x $y 0.30
    mr_pad via2 $x $y 0.14
}

# Pin order from original SPICE
array set mpins {
    and2 {A B Y VDD VSS}
    ha   {A B S C VDD VSS}
    fa   {A B CI S CO VDD VSS}
}

set external {
    A0 A1 A2 A3
    B0 B1 B2 B3
    P0 P1 P2 P3 P4 P5 P6 P7
    VDD VSS
}

# Read placement mapping
set fp [open multiplier_mapping.txt r]
set data [read $fp]
close $fp

set routes {}
set allnets {}
unset -nocomplain mxmin mxmax mbus

foreach line [split $data "\n"] {
    if {[string trim $line] eq ""} {
        continue
    }

    lassign $line id instance cell nets

    if {[llength $nets] != [llength $mpins($cell)]} {
        error "Pin count mismatch: $id"
    }

    set i 0

    foreach pin $mpins($cell) net $nets {
        findlabel $id/$pin
        set coords [box values]

        set x [expr {
            ([lindex $coords 0]+[lindex $coords 2])/2.0
        }]
        set y [expr {
            ([lindex $coords 1]+[lindex $coords 3])/2.0
        }]

        set tx $x

        if {$cell eq "and2"} {
            if {$pin eq "A"} {
                set safeY [expr {$y+0.84}]
                set y $safeY
            }

            if {$pin eq "B"} {
                set y $safeY
            }

            if {$pin eq "VDD"} {
                set tx [expr {$x-0.605}]
            }

            if {$pin eq "VSS"} {
                set tx [expr {$x+0.775}]
            }
        } else {
            # Route outside HA and FA boundaries
            set tx [expr {$x-1.2*($i+1)}]
        }

        lappend routes [list $id $cell $pin $net $x $y $tx]
        lappend allnets $net

        if {![info exists mxmin($net)]} {
            set mxmin($net) $tx
            set mxmax($net) $tx
        } else {
            set mxmin($net) [expr {min($mxmin($net),$tx)}]
            set mxmax($net) [expr {max($mxmax($net),$tx)}]
        }

        incr i
    }
}

set allnets [lsort -unique $allnets]

puts "TOTAL PIN CONNECTIONS: [llength $routes]"
puts "TOTAL NETS: [llength $allnets]"

if {[llength $routes] != 160} {
    error "Expected 160 pin connections"
}

if {[llength $allnets] != 50} {
    error "Expected 50 nets"
}

# Check separation of Metal4 tracks
set tracks {}

foreach route $routes {
    lappend tracks [lindex $route end]
}

set tracks [lsort -real $tracks]

for {set i 1} {$i < [llength $tracks]} {incr i} {
    set a [lindex $tracks [expr {$i-1}]]
    set b [lindex $tracks $i]

    if {$b-$a < 1.0} {
        error "Metal4 tracks too close: $a $b"
    }
}

# Horizontal Metal3 routing buses
set yy 54.0

foreach net $allnets {
    set mbus($net) $yy

    mr_rect metal3 \
        [expr {$mxmin($net)-0.9}] \
        [expr {$yy-0.30}] \
        [expr {$mxmax($net)+0.30}] \
        [expr {$yy+0.30}]

    set yy [expr {$yy+1.2}]
}

# Route all 160 pin connections
foreach route $routes {
    lassign $route id cell pin net x y tx

    if {$cell eq "and2"} {
        mr_access $pin $x $y
    }

    mr_rect metal3 \
        [expr {min($x,$tx)-0.30}] \
        [expr {$y-0.30}] \
        [expr {max($x,$tx)+0.30}] \
        [expr {$y+0.30}]

    mr_via3 $tx $y

    mr_rect metal4 \
        [expr {$tx-0.30}] \
        [expr {$y-0.30}] \
        [expr {$tx+0.30}] \
        [expr {$mbus($net)+0.30}]

    mr_via3 $tx $mbus($net)
}

# Label all 50 nets
foreach net $allnets {
    set yy $mbus($net)
    set xx $mxmin($net)

    box \
        [format %.3fum [expr {$xx-0.80}]] \
        [format %.3fum [expr {$yy-0.15}]] \
        [format %.3fum [expr {$xx-0.40}]] \
        [format %.3fum [expr {$yy+0.15}]]

    label $net w metal3
}

# Create all 18 external ports
set idx 1

foreach pin $external {
    port $pin make $idx

    if {$pin eq "VDD"} {
        port $pin class inout
        port $pin use power
    } elseif {$pin eq "VSS"} {
        port $pin class inout
        port $pin use ground
    } elseif {[string match "P*" $pin]} {
        port $pin class output
        port $pin use signal
    } else {
        port $pin class input
        port $pin use signal
    }

    incr idx
}

select clear
view
drc catchup
drc count total

extract all
ext2spice lvs
ext2spice -o multiplier_layout.spice

puts "MULTIPLIER ROUTING FINISHED"
puts "TOTAL CELLS: 28"
puts "TOTAL TRANSISTORS: 536"
puts "TOTAL PORTS: 18"