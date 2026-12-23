; ============================================================================
; Function: sub_FFF54CC8
; Address:  0xFFF54CC8 - 0xFFF54CE6 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E23 (sub_FFF28C7C) [Code_Near_Call]
; ============================================================================

sub_FFF54CC8:
  ; XREF IN: 0xFFF28E23(Code_Near_Call)
  FFF54CC8  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54CCE  595327            movu.b  27h[r5], r3
  FFF54CD1  FB22E9F10000      mov.l   #byte_F1E9, r2  ; XREF OUT: 0x0000F1E9:byte_F1E9
  FFF54CD7  4423              cmp     [r2], r3
  FFF54CD9  200C              beq.b   loc_FFF54CE5  ; XREF OUT: 0xFFF54CE5:loc_FFF54CE5
  FFF54CDB  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF54CE1  F054              bset    #4, [r5].b
  FFF54CE3  C323              mov.b   r3, [r2]
loc_FFF54CE5:
  ; XREF IN: 0xFFF54CD9(Code_Near_Jump)
  FFF54CE5  02                rts
