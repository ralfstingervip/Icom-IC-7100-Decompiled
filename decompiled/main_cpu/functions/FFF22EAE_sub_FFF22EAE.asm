; ============================================================================
; Function: sub_FFF22EAE
; Address:  0xFFF22EAE - 0xFFF22EBA (size=12 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF68875 (sub_FFF68862) [Code_Near_Call]
; ============================================================================

sub_FFF22EAE:
  ; XREF IN: 0xFFF22E13(Data_Offset)
  FFF22EAE  6601              mov.l   #0, r1
  FFF22EB0  05C55904          bsr.a   loc_FFF68875  ; XREF OUT: 0xFFF68875:loc_FFF68875
  FFF22EB4  6111              cmp     #1, r1
  FFF22EB6  1B                bne.s   loc_FFF22EB9  ; XREF OUT: 0xFFF22EB9:loc_FFF22EB9
  FFF22EB7  6641              mov.l   #4, r1
loc_FFF22EB9:
  ; XREF IN: 0xFFF22EB6(Code_Near_Jump)
  FFF22EB9  02                rts
