; ============================================================================
; Function: sub_FFF63132
; Address:  0xFFF63132 - 0xFFF63147 (size=21 bytes, chunks=1)
; ============================================================================

sub_FFF63132:
  FFF63132  FB42A9160100      mov.l   #byte_116A9, r4  ; XREF OUT: 0x000116A9:byte_116A9
  FFF63138  CC45              mov.b   [r4], r5
  FFF6313A  6165              cmp     #6, r5
  FFF6313C  1A                bne.s   loc_FFF63146  ; XREF OUT: 0xFFF63146:loc_FFF63146
  FFF6313D  FB42A8160100      mov.l   #byte_116A8, r4  ; XREF OUT: 0x000116A8:byte_116A8
  FFF63143  F84401            mov.b   #1, [r4]
loc_FFF63146:
  ; XREF IN: 0xFFF6313C(Code_Near_Jump)
  FFF63146  02                rts
