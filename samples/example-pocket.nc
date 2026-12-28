(G-CODE Analyzer sample: 40 x 30 mm rounded-corner pocket, 2 depth passes)
(Units: mm, absolute positioning, 3 mm flat end mill)
%
G21 G90 G17
G0 Z5
T1 M6
M3 S12000
G0 X5 Y0

(--- Pass 1: Z-1.5 ---)
G1 Z-1.5 F300
G1 X35 F1000
G3 X40 Y5 I0 J5
G1 Y25
G3 X35 Y30 I-5 J0
G1 X5
G3 X0 Y25 I0 J-5
G1 Y5
G3 X5 Y0 I5 J0

(--- Pass 2: Z-3.0, modal moves without repeating G1 ---)
G1 Z-3 F300
X35 F1000
G3 X40 Y5 I0 J5
G1 Y25
G3 X35 Y30 I-5 J0
G1 X5
G3 X0 Y25 I0 J-5
G1 Y5
G3 X5 Y0 I5 J0

(--- Center clearing with N line numbers ---)
G0 Z5
N100 G0 X10 Y10
N110 G1 Z-3 F300
N120 G1 X30 F1000
N130 Y20
N140 X10
N150 Y10

(--- Finish ---)
G0 Z10
M5
G0 X0 Y0
M30
%
