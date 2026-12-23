; ============================================================================
; Function: sub_FFF1FA65
; Address:  0xFFF1FA65 - 0xFFF1FA7C (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1FA65:
  ; XREF IN: 0xFFF7F744(Data_Offset)
  FFF1FA65  FB227CFAF1FF      mov.l   #sub_FFF1FA7C, r2  ; XREF OUT: 0xFFF1FA7C:sub_FFF1FA7C
  FFF1FA6B  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1FA71  6604              mov.l   #0, r4
  FFF1FA73  7543C8            mov.l   #-38h, r3
  FFF1FA76  39DAF1            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1FA79  6611              mov.l   #1, r1
  FFF1FA7B  02                rts
