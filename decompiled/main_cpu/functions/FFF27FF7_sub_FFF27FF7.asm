; ============================================================================
; Function: sub_FFF27FF7
; Address:  0xFFF27FF7 - 0xFFF2800A (size=19 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
; ============================================================================

sub_FFF27FF7:
  ; XREF IN: 0xFFF84AE0(Data_Offset), 0xFFF84AFC(Data_Offset)
  FFF27FF7  053E9DFE          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF27FFB  6101              cmp     #0, r1
  FFF27FFD  FCDB51            scne.l  r5
  FFF28000  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF28006  C745B2            mov.b   r5, 0B2h[r4]
  FFF28009  02                rts
