; ============================================================================
; Function: sub_FFF55CC7
; Address:  0xFFF55CC7 - 0xFFF55CF1 (size=42 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF5504E (sub_FFF54FF6) [Code_Near_Jump]
;   <- 0xFFF550B7 (sub_FFF550AD) [Code_Near_Call]
;   <- 0xFFF556AC (sub_FFF5566A) [Code_Near_Call]
;   <- 0xFFF55706 (sub_FFF556B8) [Code_Near_Call]
;   <- 0xFFF55E8A (sub_FFF55E6A) [Code_Near_Call]
; ============================================================================

sub_FFF55CC7:
  ; XREF IN: 0xFFF5504E(Code_Near_Jump), 0xFFF550B7(Code_Near_Call), 0xFFF556AC(Code_Near_Call), 0xFFF55706(Code_Near_Call), 0xFFF55E8A(Code_Near_Call)
  FFF55CC7  EF1F              mov.l   r1, r15
  FFF55CC9  6601              mov.l   #0, r1
  FFF55CCB  5B22              movu.b  r2, r2
loc_FFF55CCD:
  ; XREF IN: 0xFFF55CEE(Code_Near_Jump)
  FFF55CCD  6604              mov.l   #0, r4
  FFF55CCF  EFF3              mov.l   r15, r3
loc_FFF55CD1:
  ; XREF IN: 0xFFF55CE8(Code_Near_Jump)
  FFF55CD1  5B11              movu.b  r1, r1
  FFF55CD3  755164            cmp     #64h, r1 ; 'd'
  FFF55CD6  2306              bltu.b  loc_FFF55CDC  ; XREF OUT: 0xFFF55CDC:loc_FFF55CDC
  FFF55CD8  F834FF            mov.b   #-1, [r3]
  FFF55CDB  0B                bra.s   loc_FFF55CDE  ; XREF OUT: 0xFFF55CDE:loc_FFF55CDE
loc_FFF55CDC:
  ; XREF IN: 0xFFF55CD6(Code_Near_Jump)
  FFF55CDC  C331              mov.b   r1, [r3]
loc_FFF55CDE:
  ; XREF IN: 0xFFF55CDB(Code_Near_Jump)
  FFF55CDE  6214              add     #1, r4
  FFF55CE0  5B44              movu.b  r4, r4
  FFF55CE2  6213              add     #1, r3
  FFF55CE4  6211              add     #1, r1
  FFF55CE6  6144              cmp     #4, r4
  FFF55CE8  29E9              blt.b   loc_FFF55CD1  ; XREF OUT: 0xFFF55CD1:loc_FFF55CD1
  FFF55CEA  5B11              movu.b  r1, r1
  FFF55CEC  4721              cmp     r2, r1
  FFF55CEE  2BDF              ble.b   loc_FFF55CCD  ; XREF OUT: 0xFFF55CCD:loc_FFF55CCD
  FFF55CF0  02                rts
