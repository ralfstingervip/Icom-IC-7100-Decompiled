; ============================================================================
; Function: sub_FFF2183A
; Address:  0xFFF2183A - 0xFFF21847 (size=13 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3EB9F (sub_FFF3EB9F) [Code_Near_Call]
; ============================================================================

sub_FFF2183A:
  ; XREF IN: 0xFFF217FD(Data_Offset)
  FFF2183A  0565D301          bsr.a   sub_FFF3EB9F  ; XREF OUT: 0xFFF3EB9F:sub_FFF3EB9F
  FFF2183E  6101              cmp     #0, r1
  FFF21840  14                beq.s   loc_FFF21844  ; XREF OUT: 0xFFF21844:loc_FFF21844
  FFF21841  6621              mov.l   #2, r1
  FFF21843  02                rts
loc_FFF21844:
  ; XREF IN: 0xFFF21840(Code_Near_Jump)
  FFF21844  6601              mov.l   #0, r1
  FFF21846  02                rts
