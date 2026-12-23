; ============================================================================
; Function: sub_FFF3B08F
; Address:  0xFFF3B08F - 0xFFF3B095 (size=6 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3E411 (sub_FFF3E411) [Code_Near_Jump]
; ============================================================================

sub_FFF3B08F:
  ; XREF IN: 0xFFF86118(Data_Offset)
  FFF3B08F  6611              mov.l   #1, r1
  FFF3B091  04803300          bra.a   sub_FFF3E411  ; XREF OUT: 0xFFF3E411:sub_FFF3E411
