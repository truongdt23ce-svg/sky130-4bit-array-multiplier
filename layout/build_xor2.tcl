select clear

# Create a separate flattened cell
flatten -dotoplabels multiplier_flat
load multiplier_flat
select top cell

# Configure parasitic extraction
extract do capacitance
extract do coupling
extract do unique
extract do resistance

extresist threshold 1000
extresist minres 1000
extresist mindelay 0

# Extract R-C
extract all

# Export SPICE
ext2spice lvs
ext2spice cthresh 0
ext2spice extresist on
ext2spice -o multiplier_pex_rc.spice

select clear

puts "RC EXTRACTION FINISHED"