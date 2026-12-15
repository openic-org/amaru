v {xschem version=3.4.6 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N 80 -490 80 -450 {lab=VDD}
N 160 -490 160 -450 {lab=VSS}
N 470 -360 600 -360 {lab=Z1}
N 600 -360 600 -340 {lab=Z1}
N 420 -420 420 -380 {lab=VDD}
N 420 -340 420 -300 {lab=VSS}
N 600 -280 600 -240 {lab=VSS}
N 320 -280 320 -240 {lab=VSS}
N 320 -360 320 -340 {lab=A}
N 320 -360 380 -360 {lab=A}
N 470 -180 600 -180 {lab=Z2}
N 600 -180 600 -160 {lab=Z2}
N 420 -240 420 -200 {lab=VDD}
N 420 -160 420 -120 {lab=VSS}
N 600 -100 600 -60 {lab=VSS}
N 320 -180 380 -180 {lab=A}
C {vsource.sym} 80 -420 0 0 {name=V1 value=1.2 savecurrent=false}
C {gnd.sym} 80 -390 0 0 {name=l1 lab=GND}
C {lab_pin.sym} 80 -470 0 1 {name=p1 sig_type=std_logic lab=VDD}
C {capa.sym} 600 -310 0 0 {name=C1
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {code_shown.sym} 700 -330 0 0 {name=NGSPICE only_toplevel=false value="
.param temp=27
.tran 50p 20n
.save all
"}
C {vsource.sym} 160 -420 0 0 {name=V2 value=0 savecurrent=false}
C {gnd.sym} 160 -390 0 0 {name=l2 lab=GND}
C {lab_pin.sym} 160 -470 0 1 {name=p2 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 420 -400 0 1 {name=p3 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 420 -320 0 1 {name=p4 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 600 -260 0 1 {name=p5 sig_type=std_logic lab=VSS}
C {vsource.sym} 320 -310 0 1 {name=V3 value="dc 0 pulse 0 1.2 2n 100p 100p 2n 4n" savecurrent=false}
C {lab_pin.sym} 320 -260 0 1 {name=p6 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 320 -360 0 0 {name=p7 sig_type=std_logic lab=A}
C {lab_pin.sym} 600 -360 0 1 {name=p8 sig_type=std_logic lab=Z1}
C {code_shown.sym} 590 -460 0 0 {name=MODEL only_toplevel=false value="
.lib cornerMOSlv.lib mos_tt
"}
C {inv_gen.sym} 420 -360 0 0 {name=x1
wn_um=1
wp_um=2
schematic="inv_gen.py(@wn_um\\,@wp_um\\)"
tclcommand="edit_file [abs_sym_path inv_gen.py]"}
C {capa.sym} 600 -130 0 0 {name=C2
m=1
value=100f
footprint=1206
device="ceramic capacitor"}
C {lab_pin.sym} 420 -220 0 1 {name=p9 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 420 -140 0 1 {name=p10 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 600 -80 0 1 {name=p11 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 320 -180 0 0 {name=p13 sig_type=std_logic lab=A}
C {lab_pin.sym} 600 -180 0 1 {name=p14 sig_type=std_logic lab=Z2}
C {inv_gen.sym} 420 -180 0 0 {name=x2
wn_um=4
wp_um=8
schematic="inv_gen.py(@wn_um\\,@wp_um\\)"
tclcommand="edit_file [abs_sym_path inv_gen.py]"}
