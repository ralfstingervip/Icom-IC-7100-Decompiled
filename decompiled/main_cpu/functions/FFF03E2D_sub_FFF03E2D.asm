; ============================================================================
; Function: sub_FFF03E2D
; Address:  0xFFF03E2D - 0xFFF03E32 (size=5 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Jump]
; ============================================================================

sub_FFF03E2D:
  ; XREF IN: 0xFFF7CFD4(Data_Offset)
  FFF03E2D  6611              mov.l   #1, r1
  FFF03E2F  38CD09            bra.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
