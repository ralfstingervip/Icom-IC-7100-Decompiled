; ============================================================================
; Function: sub_FFF220CB
; Address:  0xFFF220CB - 0xFFF220DD (size=18 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF22226 (sub_FFF22226) [Code_Near_Call]
;   -> 0xFFF2A711 (sub_FFF2A711) [Code_Near_Call]
; ============================================================================

sub_FFF220CB:
  ; XREF IN: 0xFFF22099(Data_Offset)
  FFF220CB  395B01            bsr.w   sub_FFF22226  ; XREF OUT: 0xFFF22226:sub_FFF22226
  FFF220CE  6602              mov.l   #0, r2
  FFF220D0  05418600          bsr.a   sub_FFF2A711  ; XREF OUT: 0xFFF2A711:sub_FFF2A711
  FFF220D4  6101              cmp     #0, r1
  FFF220D6  14                beq.s   loc_FFF220DA  ; XREF OUT: 0xFFF220DA:loc_FFF220DA
  FFF220D7  6621              mov.l   #2, r1
  FFF220D9  02                rts
loc_FFF220DA:
  ; XREF IN: 0xFFF220D6(Code_Near_Jump)
  FFF220DA  6631              mov.l   #3, r1
  FFF220DC  02                rts
