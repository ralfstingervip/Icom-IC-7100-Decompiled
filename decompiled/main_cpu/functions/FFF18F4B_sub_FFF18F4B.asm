; ============================================================================
; Function: sub_FFF18F4B
; Address:  0xFFF18F4B - 0xFFF18FA0 (size=317 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF1CE16 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28D71 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF2906F (sub_FFF28FBC) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF05D04 (sub_FFF05D04) [Code_Near_Call]
;   -> 0xFFF05D15 (sub_FFF05D15) [Code_Near_Call]
;   -> 0xFFF18FA0 (sub_FFF18FA0) [Code_Near_Call]
;   -> 0xFFF0EA2B (sub_FFF0EA2B) [Code_Near_Call]
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF18F4B..0xFFF18FA0 ---
sub_FFF18F4B:
  ; XREF IN: 0xFFF1CE16(Code_Near_Call), 0xFFF28D71(Code_Near_Call), 0xFFF2906F(Code_Near_Call)
  FFF18F4B  FB52C2890000      mov.l   #byte_89C2, r5  ; XREF OUT: 0x000089C2:byte_89C2
  FFF18F51  F456              btst    #6, [r5].b
  FFF18F53  FCDB52            scgeu.l r5
  FFF18F56  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF18F5C  EF52              mov.l   r5, r2
  FFF18F5E  B1C5              movu.b  6[r4], r5
  FFF18F60  FB32EAD50000      mov.l   #byte_D5EA, r3  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF18F66  6105              cmp     #0, r5
  FFF18F68  17                beq.s   loc_FFF18F6F  ; XREF OUT: 0xFFF18F6F:loc_FFF18F6F
  FFF18F69  FB32F8D50000      mov.l   #byte_D5F8, r3  ; XREF OUT: 0x0000D5F8:byte_D5F8
loc_FFF18F6F:
  ; XREF IN: 0xFFF18F68(Code_Near_Jump)
  FFF18F6F  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF18F75  F454              btst    #4, [r5].b
  FFF18F77  201D              beq.b   loc_FFF18F94  ; XREF OUT: 0xFFF18F94:loc_FFF18F94
  FFF18F79  F437              btst    #7, [r3].b
  FFF18F7B  2119              bne.b   loc_FFF18F94  ; XREF OUT: 0xFFF18F94:loc_FFF18F94
  FFF18F7D  B03C              movu.b  1[r3], r4
  FFF18F7F  EF45              mov.l   r4, r5
  FFF18F81  64F5              and     #0Fh, r5
  FFF18F83  6125              cmp     #2, r5
  FFF18F85  16                beq.s   loc_FFF18F8B  ; XREF OUT: 0xFFF18F8B:loc_FFF18F8B
  FFF18F86  64F4              and     #0Fh, r4
  FFF18F88  6134              cmp     #3, r4
  FFF18F8A  1A                bne.s   loc_FFF18F94  ; XREF OUT: 0xFFF18F94:loc_FFF18F94
loc_FFF18F8B:
  ; XREF IN: 0xFFF18F85(Code_Near_Jump)
  FFF18F8B  6102              cmp     #0, r2
  FFF18F8D  210E              bne.b   loc_FFF18F9B  ; XREF OUT: 0xFFF18F9B:loc_FFF18F9B
  FFF18F8F  0575CDFE          bsr.a   sub_FFF05D04  ; XREF OUT: 0xFFF05D04:sub_FFF05D04
  FFF18F93  08                bra.s   loc_FFF18F9B  ; XREF OUT: 0xFFF18F9B:loc_FFF18F9B
loc_FFF18F94:
  ; XREF IN: 0xFFF18F77(Code_Near_Jump), 0xFFF18F7B(Code_Near_Jump), 0xFFF18F8A(Code_Near_Jump)
  FFF18F94  6102              cmp     #0, r2
  FFF18F96  15                beq.s   loc_FFF18F9B  ; XREF OUT: 0xFFF18F9B:loc_FFF18F9B
  FFF18F97  057ECDFE          bsr.a   sub_FFF05D15  ; XREF OUT: 0xFFF05D15:sub_FFF05D15
loc_FFF18F9B:
  ; XREF IN: 0xFFF18F8D(Code_Near_Jump), 0xFFF18F93(Code_Near_Jump), 0xFFF18F96(Code_Near_Jump)
  FFF18F9B  390500            bsr.w   sub_FFF18FA0  ; XREF OUT: 0xFFF18FA0:sub_FFF18FA0
  FFF18F9E  2E22              bra.b   loc_FFF18FC0  ; XREF OUT: 0xFFF18FC0:loc_FFF18FC0
; --- Chunk 0xFFF18FC0..0xFFF190A8 ---
loc_FFF18FC0:
  ; XREF IN: 0xFFF18F9E(Code_Near_Jump)
  FFF18FC0  6E69              pushm   r6-r9
  FFF18FC2  6606              mov.l   #0, r6
  FFF18FC4  FB527ADA0000      mov.l   #byte_DA7A, r5  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF18FCA  EF68              mov.l   r6, r8
  FFF18FCC  EF69              mov.l   r6, r9
  FFF18FCE  EF67              mov.l   r6, r7
  FFF18FD0  F55001            btst    #0, 1[r5].b
  FFF18FD3  2175              bne.b   loc_FFF19048  ; XREF OUT: 0xFFF19048:loc_FFF19048
  FFF18FD5  05565AFF          bsr.a   sub_FFF0EA2B  ; XREF OUT: 0xFFF0EA2B:sub_FFF0EA2B
  FFF18FD9  6101              cmp     #0, r1
  FFF18FDB  216D              bne.b   loc_FFF19048  ; XREF OUT: 0xFFF19048:loc_FFF19048
  FFF18FDD  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF18FE3  F451              btst    #1, [r5].b
  FFF18FE5  206E              beq.b   loc_FFF19053  ; XREF OUT: 0xFFF19053:loc_FFF19053
  FFF18FE7  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF18FED  B04C              movu.b  1[r4], r4
  FFF18FEF  64F4              and     #0Fh, r4
  FFF18FF1  6124              cmp     #2, r4
  FFF18FF3  15                beq.s   loc_FFF18FF8  ; XREF OUT: 0xFFF18FF8:loc_FFF18FF8
  FFF18FF4  6134              cmp     #3, r4
  FFF18FF6  210F              bne.b   loc_FFF19005  ; XREF OUT: 0xFFF19005:loc_FFF19005
loc_FFF18FF8:
  ; XREF IN: 0xFFF18FF3(Code_Near_Jump)
  FFF18FF8  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF18FFE  F455              btst    #5, [r5].b
  FFF19000  15                beq.s   loc_FFF19005  ; XREF OUT: 0xFFF19005:loc_FFF19005
  FFF19001  6616              mov.l   #1, r6
  FFF19003  2E50              bra.b   loc_FFF19053  ; XREF OUT: 0xFFF19053:loc_FFF19053
loc_FFF19005:
  ; XREF IN: 0xFFF18FF6(Code_Near_Jump), 0xFFF19000(Code_Near_Jump)
  FFF19005  6144              cmp     #4, r4
  FFF19007  2018              beq.b   loc_FFF1901F  ; XREF OUT: 0xFFF1901F:loc_FFF1901F
  FFF19009  6154              cmp     #5, r4
  FFF1900B  2014              beq.b   loc_FFF1901F  ; XREF OUT: 0xFFF1901F:loc_FFF1901F
  FFF1900D  6174              cmp     #7, r4
  FFF1900F  2144              bne.b   loc_FFF19053  ; XREF OUT: 0xFFF19053:loc_FFF19053
  FFF19011  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF19017  F453              btst    #3, [r5].b
  FFF19019  203A              beq.b   loc_FFF19053  ; XREF OUT: 0xFFF19053:loc_FFF19053
  FFF1901B  6619              mov.l   #1, r9
  FFF1901D  2E36              bra.b   loc_FFF19053  ; XREF OUT: 0xFFF19053:loc_FFF19053
loc_FFF1901F:
  ; XREF IN: 0xFFF19007(Code_Near_Jump), 0xFFF1900B(Code_Near_Jump)
  FFF1901F  05A65402          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF19023  6101              cmp     #0, r1
  FFF19025  212E              bne.b   loc_FFF19053  ; XREF OUT: 0xFFF19053:loc_FFF19053
  FFF19027  FB5E02C008        mov.l   #byte_8C002, r5  ; XREF OUT: 0x0008C002:byte_8C002
  FFF1902C  F55440            btst    #4, 40h[r5].b
  FFF1902F  FCDB52            scgeu.l r5
  FFF19032  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF19038  EF58              mov.l   r5, r8
  FFF1903A  5A355B01          movu.b  15Bh[r3], r5
  FFF1903E  6105              cmp     #0, r5
  FFF19040  FCDB51            scne.l  r5
  FFF19043  FC3758            xor     r5, r8
  FFF19046  2E0D              bra.b   loc_FFF19053  ; XREF OUT: 0xFFF19053:loc_FFF19053
loc_FFF19048:
  ; XREF IN: 0xFFF18FD3(Code_Near_Jump), 0xFFF18FDB(Code_Near_Jump)
  FFF19048  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF1904E  F451              btst    #1, [r5].b
  FFF19050  13                beq.s   loc_FFF19053  ; XREF OUT: 0xFFF19053:loc_FFF19053
  FFF19051  6617              mov.l   #1, r7
loc_FFF19053:
  ; XREF IN: 0xFFF18FE5(Code_Near_Jump), 0xFFF19003(Code_Near_Jump), 0xFFF1900F(Code_Near_Jump), 0xFFF19019(Code_Near_Jump), 0xFFF1901D(Code_Near_Jump), 0xFFF19025(Code_Near_Jump), 0xFFF19046(Code_Near_Jump), 0xFFF19050(Code_Near_Jump)
  FFF19053  FB523AAA0000      mov.l   #byte_AA3A, r5  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF19059  F457              btst    #7, [r5].b
  FFF1905B  FCDB42            scgeu.l r4
  FFF1905E  4764              cmp     r6, r4
  FFF19060  200F              beq.b   loc_FFF1906F  ; XREF OUT: 0xFFF1906F:loc_FFF1906F
  FFF19062  7C04              btst    #0, r4
  FFF19064  FCFC53            bmltu   #7, [r5].b
  FFF19067  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1906D  F046              bset    #6, [r4].b
loc_FFF1906F:
  ; XREF IN: 0xFFF19060(Code_Near_Jump)
  FFF1906F  6107              cmp     #0, r7
  FFF19071  211E              bne.b   loc_FFF1908F  ; XREF OUT: 0xFFF1908F:loc_FFF1908F
  FFF19073  F456              btst    #6, [r5].b
  FFF19075  FCDB42            scgeu.l r4
  FFF19078  EF42              mov.l   r4, r2
  FFF1907A  EF43              mov.l   r4, r3
  FFF1907C  5B84              movu.b  r8, r4
  FFF1907E  4743              cmp     r4, r3
  FFF19080  200F              beq.b   loc_FFF1908F  ; XREF OUT: 0xFFF1908F:loc_FFF1908F
  FFF19082  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF19088  F046              bset    #6, [r4].b
  FFF1908A  7C02              btst    #0, r2
  FFF1908C  FCF853            bmltu   #6, [r5].b
loc_FFF1908F:
  ; XREF IN: 0xFFF19071(Code_Near_Jump), 0xFFF19080(Code_Near_Jump)
  FFF1908F  F455              btst    #5, [r5].b
  FFF19091  FCDB42            scgeu.l r4
  FFF19094  4794              cmp     r9, r4
  FFF19096  200F              beq.b   loc_FFF190A5  ; XREF OUT: 0xFFF190A5:loc_FFF190A5
  FFF19098  7C04              btst    #0, r4
  FFF1909A  FCF453            bmltu   #5, [r5].b
  FFF1909D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF190A3  F056              bset    #6, [r5].b
loc_FFF190A5:
  ; XREF IN: 0xFFF19096(Code_Near_Jump)
  FFF190A5  3F6904            rtsd    #10h, r6-r9
