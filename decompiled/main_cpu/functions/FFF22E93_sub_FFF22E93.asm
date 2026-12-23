; ============================================================================
; Function: sub_FFF22E93
; Address:  0xFFF22E93 - 0xFFF22E9C (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF68862 (sub_FFF68862) [Code_Near_Call]
; ============================================================================

sub_FFF22E93:
  ; XREF IN: 0xFFF22E19(Data_Offset)
  FFF22E93  6601              mov.l   #0, r1
  FFF22E95  05CD5904          bsr.a   sub_FFF68862  ; XREF OUT: 0xFFF68862:sub_FFF68862
  FFF22E99  6601              mov.l   #0, r1
  FFF22E9B  02                rts
