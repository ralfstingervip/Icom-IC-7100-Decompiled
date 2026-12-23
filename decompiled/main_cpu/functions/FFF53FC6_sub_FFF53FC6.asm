; ============================================================================
; Function: sub_FFF53FC6
; Address:  0xFFF53FC6 - 0xFFF54024 (size=94 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF5361A (sub_FFF535CF) [Code_Near_Jump]
;   <- 0xFFF5362D (sub_FFF5361D) [Code_Near_Jump]
;   <- 0xFFF5372E (sub_FFF53710) [Code_Near_Call]
;   <- 0xFFF538A6 (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF53A0F (sub_FFF53958) [Code_Near_Call]
;   <- 0xFFF53ACB (sub_FFF53AA8) [Code_Near_Jump]
;   <- 0xFFF53CEA (sub_FFF53CE1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF53FC6:
  ; XREF IN: 0xFFF5361A(Code_Near_Jump), 0xFFF5362D(Code_Near_Jump), 0xFFF5372E(Code_Near_Call), 0xFFF538A6(Code_Near_Call), 0xFFF53A0F(Code_Near_Call), 0xFFF53ACB(Code_Near_Jump), 0xFFF53CEA(Code_Near_Call)
  FFF53FC6  6E69              pushm   r6-r9
  FFF53FC8  6040              sub     #4, sp
  FFF53FCA  660F              mov.l   #0, r15
  FFF53FCC  73FE4F8E01        add     #18E4Fh, r15, r14
  FFF53FD1  E30E              mov.l   r14, 4+var_4[sp]
  FFF53FD3  6649              mov.l   #4, r9
  FFF53FD5  FB72FC080000      mov.l   #byte_8FC, r7  ; XREF OUT: 0x000008FC:byte_8FC
  FFF53FDB  FB82C0F10000      mov.l   #byte_F1C0, r8  ; XREF OUT: 0x0000F1C0:byte_F1C0
  FFF53FE1  FB6280F10000      mov.l   #byte_F180, r6  ; XREF OUT: 0x0000F180:byte_F180
loc_FFF53FE7:
  ; XREF IN: 0xFFF5401F(Code_Near_Jump)
  FFF53FE7  5884              movu.b  [r8], r4
  FFF53FE9  7554FF            cmp     #-1, r4
  FFF53FEC  210E              bne.b   loc_FFF53FFA  ; XREF OUT: 0xFFF53FFA:loc_FFF53FFA
  FFF53FEE  EF61              mov.l   r6, r1
  FFF53FF0  754310            mov.l   #10h, r3
  FFF53FF3  754220            mov.l   #20h, r2 ; ' '
  FFF53FF6  7F88              sstr.b
  FFF53FF8  2E1C              bra.b   loc_FFF54014  ; XREF OUT: 0xFFF54014:loc_FFF54014
loc_FFF53FFA:
  ; XREF IN: 0xFFF53FEC(Code_Near_Jump)
  FFF53FFA  FB3244CF0000      mov.l   #byte_CF44, r3  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF54000  FEC435            movu.b  [r4, r3], r5
  FFF54003  EC01              mov.l   4+var_4[sp], r1
  FFF54005  6C45              shll    #4, r5
  FFF54007  4B51              add     r5, r1
  FFF54009  EF62              mov.l   r6, r2
  FFF5400B  6001              sub     #0, r1
  FFF5400D  754310            mov.l   #10h, r3
  FFF54010  059E35FC          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
loc_FFF54014:
  ; XREF IN: 0xFFF53FF8(Code_Near_Jump)
  FFF54014  FD3885            movu.b  [r8+], r5
  FFF54017  716610            add     #10h, r6, r6
  FFF5401A  FD2175            mov.w   r5, [r7+]
  FFF5401D  6019              sub     #1, r9
  FFF5401F  21C8              bne.b   loc_FFF53FE7  ; XREF OUT: 0xFFF53FE7:loc_FFF53FE7
  FFF54021  3F6905            rtsd    #14h, r6-r9
