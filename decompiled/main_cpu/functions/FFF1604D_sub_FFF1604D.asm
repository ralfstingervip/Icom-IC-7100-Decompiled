; ============================================================================
; Function: sub_FFF1604D
; Address:  0xFFF1604D - 0xFFF160A6 (size=89 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF16041 (sub_FFF15FF2) [Code_Near_Call]
;   <- 0xFFF160AB (sub_FFF160A6) [Code_Near_Jump]
;   <- 0xFFF160D5 (sub_FFF160AD) [Code_Near_Call]
;   <- 0xFFF160F8 (sub_FFF160AD) [Code_Near_Call]
;   <- 0xFFF1649C (sub_FFF1647D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1B3E2 (sub_FFF1B3E2) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
; ============================================================================

sub_FFF1604D:
  ; XREF IN: 0xFFF16041(Code_Near_Call), 0xFFF160AB(Code_Near_Jump), 0xFFF160D5(Code_Near_Call), 0xFFF160F8(Code_Near_Call), 0xFFF1649C(Code_Near_Call)
  FFF1604D  6E67              pushm   r6-r7
  FFF1604F  FB72E0050000      mov.l   #byte_5E0, r7  ; XREF OUT: 0x000005E0:byte_5E0
  FFF16055  EF16              mov.l   r1, r6
  FFF16057  EC71              mov.l   [r7], r1
  FFF16059  497105            add     5[r7], r1
  FFF1605C  05865300          bsr.a   sub_FFF1B3E2  ; XREF OUT: 0xFFF1B3E2:sub_FFF1B3E2
  FFF16060  6101              cmp     #0, r1
  FFF16062  1C                bne.s   loc_FFF16066  ; XREF OUT: 0xFFF16066:loc_FFF16066
  FFF16063  6611              mov.l   #1, r1
  FFF16065  0B                bra.s   loc_FFF16068  ; XREF OUT: 0xFFF16068:loc_FFF16068
loc_FFF16066:
  ; XREF IN: 0xFFF16062(Code_Near_Jump)
  FFF16066  6621              mov.l   #2, r1
loc_FFF16068:
  ; XREF IN: 0xFFF16065(Code_Near_Jump), 0xFFF1608C(Code_Near_Jump)
  FFF16068  B175              movu.b  4[r7], r5
  FFF1606A  B17A              movu.b  5[r7], r2
  FFF1606C  EC73              mov.l   [r7], r3
  FFF1606E  7154FF            add     #-1, r5, r4
  FFF16071  4B23              add     r2, r3
  FFF16073  4324              sub     r2, r4
  FFF16075  08                bra.s   loc_FFF1607D  ; XREF OUT: 0xFFF1607D:loc_FFF1607D
loc_FFF16076:
  ; XREF IN: 0xFFF16081(Code_Near_Jump)
  FFF16076  B03D              movu.b  1[r3], r5
  FFF16078  6014              sub     #1, r4
  FFF1607A  FD2035            mov.b   r5, [r3+]
loc_FFF1607D:
  ; XREF IN: 0xFFF16075(Code_Near_Jump)
  FFF1607D  5B44              movu.b  r4, r4
  FFF1607F  6104              cmp     #0, r4
  FFF16081  21F5              bne.b   loc_FFF16076  ; XREF OUT: 0xFFF16076:loc_FFF16076
  FFF16083  F83420            mov.b   #20h, [r3] ; ' '
  FFF16086  6011              sub     #1, r1
  FFF16088  5B11              movu.b  r1, r1
  FFF1608A  6101              cmp     #0, r1
  FFF1608C  21DC              bne.b   loc_FFF16068  ; XREF OUT: 0xFFF16068:loc_FFF16068
  FFF1608E  5B66              movu.b  r6, r6
  FFF16090  6116              cmp     #1, r6
  FFF16092  2111              bne.b   loc_FFF160A3  ; XREF OUT: 0xFFF160A3:loc_FFF160A3
  FFF16094  6601              mov.l   #0, r1
  FFF16096  39F1E4            bsr.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF16099  6605              mov.l   #0, r5
  FFF1609B  81F5              mov.b   r5, 6[r7]
  FFF1609D  8275              mov.b   r5, 8[r7]
  FFF1609F  85F5              mov.b   r5, 16h[r7]
  FFF160A1  857D              mov.b   r5, 15h[r7]
loc_FFF160A3:
  ; XREF IN: 0xFFF16092(Code_Near_Jump)
  FFF160A3  3F6702            rtsd    #8, r6-r7
