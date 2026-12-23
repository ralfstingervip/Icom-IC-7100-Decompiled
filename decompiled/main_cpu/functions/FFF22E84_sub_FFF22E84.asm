; ============================================================================
; Function: sub_FFF22E84
; Address:  0xFFF22E84 - 0xFFF22E93 (size=15 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF68862 (sub_FFF68862) [Code_Near_Call]
; ============================================================================

sub_FFF22E84:
  ; XREF IN: 0xFFF22E21(Data_Offset)
  FFF22E84  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF22E8A  5851              movu.b  [r5], r1
  FFF22E8C  05D65904          bsr.a   sub_FFF68862  ; XREF OUT: 0xFFF68862:sub_FFF68862
  FFF22E90  6601              mov.l   #0, r1
  FFF22E92  02                rts
