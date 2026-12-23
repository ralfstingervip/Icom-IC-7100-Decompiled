; ============================================================================
; Function: sub_FFF345E4
; Address:  0xFFF345E4 - 0xFFF345EB (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF50BFB (sub_FFF50BFB) [Code_Near_Call]
; ============================================================================

sub_FFF345E4:
  ; XREF IN: 0xFFF7FC40(Data_Offset)
  FFF345E4  0517C601          bsr.a   sub_FFF50BFB  ; XREF OUT: 0xFFF50BFB:sub_FFF50BFB
  FFF345E8  6601              mov.l   #0, r1
  FFF345EA  02                rts
