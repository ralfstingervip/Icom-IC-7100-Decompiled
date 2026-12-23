; ============================================================================
; Function: sub_FFF7736E
; Address:  0xFFF7736E - 0xFFF77385 (size=23 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF73A93 (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF73AD1 (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF7482A (sub_FFF747FB) [Code_Near_Call]
;   <- 0xFFF7498D (sub_FFF748B9) [Code_Near_Call]
;   <- 0xFFF749B8 (sub_FFF748B9) [Code_Near_Call]
;   <- 0xFFF74B1C (sub_FFF74A9C) [Code_Near_Call]
; ============================================================================

sub_FFF7736E:
  ; XREF IN: 0xFFF73A93(Code_Near_Call), 0xFFF73AD1(Code_Near_Call), 0xFFF7482A(Code_Near_Call), 0xFFF7498D(Code_Near_Call), 0xFFF749B8(Code_Near_Call), 0xFFF74B1C(Code_Near_Call)
  FFF7736E  EC13              mov.l   [r1], r3
  FFF77370  6103              cmp     #0, r3
  FFF77372  2012              beq.b   loc_FFF77384  ; XREF OUT: 0xFFF77384:loc_FFF77384
  FFF77374  B934              movu.w  8[r3], r4
  FFF77376  7C84              btst    #8, r4
  FFF77378  200C              beq.b   loc_FFF77384  ; XREF OUT: 0xFFF77384:loc_FFF77384
  FFF7737A  7A84              bclr    #8, r4
  FFF7737C  9134              mov.w   r4, 8[r3]
  FFF7737E  6102              cmp     #0, r2
  FFF77380  14                beq.s   loc_FFF77384  ; XREF OUT: 0xFFF77384:loc_FFF77384
  FFF77381  F836FF            mov.l   #-1, [r3]
loc_FFF77384:
  ; XREF IN: 0xFFF77372(Code_Near_Jump), 0xFFF77378(Code_Near_Jump), 0xFFF77380(Code_Near_Jump)
  FFF77384  02                rts
