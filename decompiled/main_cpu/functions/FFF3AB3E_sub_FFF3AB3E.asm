; ============================================================================
; Function: sub_FFF3AB3E
; Address:  0xFFF3AB3E - 0xFFF3AB5C (size=30 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3AC5E (sub_FFF3AC5E) [Code_Near_Call]
; ============================================================================

sub_FFF3AB3E:
  ; XREF IN: 0xFFF3AB16(Data_Offset)
  FFF3AB3E  6602              mov.l   #0, r2
  FFF3AB40  EF21              mov.l   r2, r1
  FFF3AB42  0D                bra.s   loc_FFF3AB47  ; XREF OUT: 0xFFF3AB47:loc_FFF3AB47
loc_FFF3AB43:
  ; XREF IN: 0xFFF3AB10(Data_Offset)
  FFF3AB43  6642              mov.l   #4, r2
  FFF3AB45  6611              mov.l   #1, r1
loc_FFF3AB47:
  ; XREF IN: 0xFFF3AB42(Code_Near_Jump)
  FFF3AB47  7EA6              push.l  r6
  FFF3AB49  EF26              mov.l   r2, r6
  FFF3AB4B  6602              mov.l   #0, r2
  FFF3AB4D  5B11              movu.b  r1, r1
  FFF3AB4F  390F01            bsr.w   sub_FFF3AC5E  ; XREF OUT: 0xFFF3AC5E:sub_FFF3AC5E
  FFF3AB52  6101              cmp     #0, r1
  FFF3AB54  1B                bne.s   loc_FFF3AB57  ; XREF OUT: 0xFFF3AB57:loc_FFF3AB57
  FFF3AB55  6626              mov.l   #2, r6
loc_FFF3AB57:
  ; XREF IN: 0xFFF3AB54(Code_Near_Jump)
  FFF3AB57  5B61              movu.b  r6, r1
  FFF3AB59  3F6601            rtsd    #4, r6-r6
