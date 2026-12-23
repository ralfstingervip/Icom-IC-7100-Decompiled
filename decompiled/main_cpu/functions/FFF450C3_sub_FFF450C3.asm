; ============================================================================
; Function: sub_FFF450C3
; Address:  0xFFF450C3 - 0xFFF450DB (size=24 bytes, chunks=1)
; ============================================================================

sub_FFF450C3:
  FFF450C3  FB32DE370000      mov.l   #byte_37DE, r3  ; XREF OUT: 0x000037DE:byte_37DE
  FFF450C9  5F11              movu.w  r1, r1
  FFF450CB  06C431            cmp     [r3].uw, r1
  FFF450CE  200C              beq.b   loc_FFF450DA  ; XREF OUT: 0xFFF450DA:loc_FFF450DA
  FFF450D0  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF450D6  F052              bset    #2, [r5].b
  FFF450D8  D331              mov.w   r1, [r3]
loc_FFF450DA:
  ; XREF IN: 0xFFF450CE(Code_Near_Jump)
  FFF450DA  02                rts
