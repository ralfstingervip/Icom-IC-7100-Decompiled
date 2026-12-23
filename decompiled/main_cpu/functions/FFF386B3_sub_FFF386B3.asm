; ============================================================================
; Function: sub_FFF386B3
; Address:  0xFFF386B3 - 0xFFF386C8 (size=21 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF550BC (sub_FFF550BC) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF386B3:
  ; XREF IN: 0xFFF386DC(Data_Offset)
  FFF386B3  6611              mov.l   #1, r1
  FFF386B5  0507CA01          bsr.a   sub_FFF550BC  ; XREF OUT: 0xFFF550BC:sub_FFF550BC
  FFF386B9  6101              cmp     #0, r1
  FFF386BB  210C              bne.b   loc_FFF386C7  ; XREF OUT: 0xFFF386C7:loc_FFF386C7
  FFF386BD  3921ED            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF386C0  75417D            mov.l   #7Dh, r1 ; '}'
  FFF386C3  042A3A00          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF386C7:
  ; XREF IN: 0xFFF386BB(Code_Near_Jump)
  FFF386C7  02                rts
