; ============================================================================
; Function: sub_FFF22CEA
; Address:  0xFFF22CEA - 0xFFF22CF3 (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF22CEA:
  ; XREF IN: 0xFFF22CC0(Data_Offset)
  FFF22CEA  66E1              mov.l   #0Eh, r1
  FFF22CEC  05019401          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF22CF0  6601              mov.l   #0, r1
  FFF22CF2  02                rts
