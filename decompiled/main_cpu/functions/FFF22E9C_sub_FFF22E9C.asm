; ============================================================================
; Function: sub_FFF22E9C
; Address:  0xFFF22E9C - 0xFFF22EAE (size=18 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF68875 (sub_FFF68862) [Code_Near_Call]
; ============================================================================

sub_FFF22E9C:
  ; XREF IN: 0xFFF22E27(Data_Offset)
  FFF22E9C  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF22EA2  5851              movu.b  [r5], r1
  FFF22EA4  05D15904          bsr.a   loc_FFF68875  ; XREF OUT: 0xFFF68875:loc_FFF68875
  FFF22EA8  6111              cmp     #1, r1
  FFF22EAA  1B                bne.s   loc_FFF22EAD  ; XREF OUT: 0xFFF22EAD:loc_FFF22EAD
  FFF22EAB  6641              mov.l   #4, r1
loc_FFF22EAD:
  ; XREF IN: 0xFFF22EAA(Code_Near_Jump)
  FFF22EAD  02                rts
