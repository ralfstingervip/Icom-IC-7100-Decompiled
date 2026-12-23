; ============================================================================
; Function: sub_FFF6109D
; Address:  0xFFF6109D - 0xFFF610AE (size=17 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF79655 (sub_FFF79655) [Code_Near_Call]
; ============================================================================

sub_FFF6109D:
  ; XREF IN: 0xFFF8770C(Data_Offset)
  FFF6109D  A902              mov.l   arg_C[sp], r2
  FFF6109F  A889              mov.l   arg_8[sp], r1
  FFF610A1  05B48501          bsr.a   sub_FFF79655  ; XREF OUT: 0xFFF79655:sub_FFF79655
  FFF610A5  A90D              mov.l   arg_10[sp], r5
  FFF610A7  E351              mov.l   r1, [r5]
  FFF610A9  FD745100          min     #0, r1
  FFF610AD  02                rts
