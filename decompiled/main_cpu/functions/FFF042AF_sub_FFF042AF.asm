; ============================================================================
; Function: sub_FFF042AF
; Address:  0xFFF042AF - 0xFFF042B4 (size=5 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Jump]
; ============================================================================

sub_FFF042AF:
  ; XREF IN: 0xFFF7CFF0(Data_Offset)
  FFF042AF  6611              mov.l   #1, r1
  FFF042B1  384B05            bra.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
