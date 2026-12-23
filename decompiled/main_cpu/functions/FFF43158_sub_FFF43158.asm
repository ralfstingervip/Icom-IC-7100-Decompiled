; ============================================================================
; Function: sub_FFF43158
; Address:  0xFFF43158 - 0xFFF43170 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BC94 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF43222 (sub_FFF43222) [Code_Near_Jump]
; ============================================================================

sub_FFF43158:
  ; XREF IN: 0xFFF1BC94(Code_Near_Call)
  FFF43158  FB5269DB0000      mov.l   #byte_DB69, r5  ; XREF OUT: 0x0000DB69:byte_DB69
  FFF4315E  F057              bset    #7, [r5].b
  FFF43160  F05E              bclr    #6, [r5].b
  FFF43162  F05D              bclr    #5, [r5].b
  FFF43164  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF4316A  3C4200            mov.b   #0, 2[r4]
  FFF4316D  38B500            bra.w   sub_FFF43222  ; XREF OUT: 0xFFF43222:sub_FFF43222
