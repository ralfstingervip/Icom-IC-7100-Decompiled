; ============================================================================
; Function: sub_FFF54F9A
; Address:  0xFFF54F9A - 0xFFF54FF6 (size=92 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF3B28B (sub_FFF3B27E) [Code_Near_Call]
;   <- 0xFFF3B3A2 (sub_FFF3B395) [Code_Near_Call]
;   <- 0xFFF3B3B6 (sub_FFF3B3A9) [Code_Near_Call]
;   <- 0xFFF3B3CA (sub_FFF3B3BD) [Code_Near_Call]
;   <- 0xFFF3B3DE (sub_FFF3B3D1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF55093 (sub_FFF55093) [Code_Near_Jump]
; ============================================================================

sub_FFF54F9A:
  ; XREF IN: 0xFFF3B28B(Code_Near_Call), 0xFFF3B3A2(Code_Near_Call), 0xFFF3B3B6(Code_Near_Call), 0xFFF3B3CA(Code_Near_Call), 0xFFF3B3DE(Code_Near_Call)
  FFF54F9A  7EA6              push.l  r6
  FFF54F9C  FB621AF20000      mov.l   #byte_F21A, r6  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF54FA2  5B13              movu.b  r1, r3
  FFF54FA4  6602              mov.l   #0, r2
  FFF54FA6  C361              mov.b   r1, [r6]
  FFF54FA8  6113              cmp     #1, r3
  FFF54FAA  12                beq.s   loc_FFF54FB4  ; XREF OUT: 0xFFF54FB4:loc_FFF54FB4
  FFF54FAB  6123              cmp     #2, r3
  FFF54FAD  17                beq.s   loc_FFF54FB4  ; XREF OUT: 0xFFF54FB4:loc_FFF54FB4
  FFF54FAE  6143              cmp     #4, r3
  FFF54FB0  2030              beq.b   loc_FFF54FE0  ; XREF OUT: 0xFFF54FE0:loc_FFF54FE0
  FFF54FB2  2E3D              bra.b   loc_FFF54FEF  ; XREF OUT: 0xFFF54FEF:loc_FFF54FEF
loc_FFF54FB4:
  ; XREF IN: 0xFFF54FAA(Code_Near_Jump), 0xFFF54FAD(Code_Near_Jump)
  FFF54FB4  FBF287D10000      mov.l   #byte_D187, r15  ; XREF OUT: 0x0000D187:byte_D187
  FFF54FBA  59F402            movu.b  2[r15], r4
  FFF54FBD  6124              cmp     #2, r4
  FFF54FBF  15                beq.s   loc_FFF54FC4  ; XREF OUT: 0xFFF54FC4:loc_FFF54FC4
  FFF54FC0  6134              cmp     #3, r4
  FFF54FC2  212D              bne.b   loc_FFF54FEF  ; XREF OUT: 0xFFF54FEF:loc_FFF54FEF
loc_FFF54FC4:
  ; XREF IN: 0xFFF54FBF(Code_Near_Jump)
  FFF54FC4  59F103            movu.b  3[r15], r1
  FFF54FC7  75511B            cmp     #1Bh, r1
  FFF54FCA  2A25              bgt.b   loc_FFF54FEF  ; XREF OUT: 0xFFF54FEF:loc_FFF54FEF
  FFF54FCC  6113              cmp     #1, r3
  FFF54FCE  12                beq.s   loc_FFF54FD8  ; XREF OUT: 0xFFF54FD8:loc_FFF54FD8
  FFF54FCF  6123              cmp     #2, r3
  FFF54FD1  211E              bne.b   loc_FFF54FEF  ; XREF OUT: 0xFFF54FEF:loc_FFF54FEF
  FFF54FD3  6134              cmp     #3, r4
  FFF54FD5  17                beq.s   loc_FFF54FDC  ; XREF OUT: 0xFFF54FDC:loc_FFF54FDC
  FFF54FD6  2E19              bra.b   loc_FFF54FEF  ; XREF OUT: 0xFFF54FEF:loc_FFF54FEF
loc_FFF54FD8:
  ; XREF IN: 0xFFF54FCE(Code_Near_Jump)
  FFF54FD8  6124              cmp     #2, r4
  FFF54FDA  2115              bne.b   loc_FFF54FEF  ; XREF OUT: 0xFFF54FEF:loc_FFF54FEF
loc_FFF54FDC:
  ; XREF IN: 0xFFF54FD5(Code_Near_Jump)
  FFF54FDC  EF12              mov.l   r1, r2
  FFF54FDE  2E11              bra.b   loc_FFF54FEF  ; XREF OUT: 0xFFF54FEF:loc_FFF54FEF
loc_FFF54FE0:
  ; XREF IN: 0xFFF54FB0(Code_Near_Jump)
  FFF54FE0  FBF287D10000      mov.l   #byte_D187, r15  ; XREF OUT: 0x0000D187:byte_D187
  FFF54FE6  58F4              movu.b  [r15], r4
  FFF54FE8  75541B            cmp     #1Bh, r4
  FFF54FEB  2804              bge.b   loc_FFF54FEF  ; XREF OUT: 0xFFF54FEF:loc_FFF54FEF
  FFF54FED  EF42              mov.l   r4, r2
loc_FFF54FEF:
  ; XREF IN: 0xFFF54FB2(Code_Near_Jump), 0xFFF54FC2(Code_Near_Jump), 0xFFF54FCA(Code_Near_Jump), 0xFFF54FD1(Code_Near_Jump), 0xFFF54FD6(Code_Near_Jump), 0xFFF54FDA(Code_Near_Jump), 0xFFF54FDE(Code_Near_Jump), 0xFFF54FEB(Code_Near_Jump)
  FFF54FEF  806A              mov.b   r2, 1[r6]
  FFF54FF1  7EB6              pop     r6
  FFF54FF3  38A000            bra.w   sub_FFF55093  ; XREF OUT: 0xFFF55093:sub_FFF55093
