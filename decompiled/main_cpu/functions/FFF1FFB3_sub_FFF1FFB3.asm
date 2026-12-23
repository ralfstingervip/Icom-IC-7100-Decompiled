; ============================================================================
; Function: sub_FFF1FFB3
; Address:  0xFFF1FFB3 - 0xFFF1FFC4 (size=17 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF59FB1 (sub_FFF59FB1) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1FFB3:
  ; XREF IN: 0xFFF1FF99(Data_Offset)
  FFF1FFB3  05FE9F03          bsr.a   sub_FFF59FB1  ; XREF OUT: 0xFFF59FB1:sub_FFF59FB1
  FFF1FFB7  6101              cmp     #0, r1
  FFF1FFB9  10                beq.s   loc_FFF1FFC1  ; XREF OUT: 0xFFF1FFC1:loc_FFF1FFC1
  FFF1FFBA  75418C            mov.l   #-74h, r1
  FFF1FFBD  0530C101          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF1FFC1:
  ; XREF IN: 0xFFF1FFB9(Code_Near_Jump)
  FFF1FFC1  6601              mov.l   #0, r1
  FFF1FFC3  02                rts
