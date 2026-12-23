; ============================================================================
; Function: sub_FFF146A7
; Address:  0xFFF146A7 - 0xFFF146B0 (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF156DF (sub_FFF156DF) [Code_Near_Call]
; ============================================================================

sub_FFF146A7:
  ; XREF IN: 0xFFF23BA0(Data_Offset)
  FFF146A7  F81404            mov.b   #4, [r1]
  FFF146AA  393510            bsr.w   sub_FFF156DF  ; XREF OUT: 0xFFF156DF:sub_FFF156DF
  FFF146AD  6621              mov.l   #2, r1
  FFF146AF  02                rts
