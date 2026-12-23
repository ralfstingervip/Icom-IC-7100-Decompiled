; ============================================================================
; Function: sub_FFF38B4E
; Address:  0xFFF38B4E - 0xFFF38B74 (size=38 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF5329A (sub_FFF5329A) [Code_Near_Call]
;   -> 0xFFF53336 (sub_FFF53336) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38B4E:
  ; XREF IN: 0xFFF80D9C(Data_Offset)
  FFF38B4E  7EA6              push.l  r6
  FFF38B50  EF16              mov.l   r1, r6
  FFF38B52  0548A701          bsr.a   sub_FFF5329A  ; XREF OUT: 0xFFF5329A:sub_FFF5329A
  FFF38B56  6101              cmp     #0, r1
  FFF38B58  16                beq.s   loc_FFF38B5E  ; XREF OUT: 0xFFF38B5E:loc_FFF38B5E
  FFF38B59  F86400            mov.b   #0, [r6]
  FFF38B5C  2E13              bra.b   loc_FFF38B6F  ; XREF OUT: 0xFFF38B6F:loc_FFF38B6F
loc_FFF38B5E:
  ; XREF IN: 0xFFF38B58(Code_Near_Jump)
  FFF38B5E  6601              mov.l   #0, r1
  FFF38B60  05D6A701          bsr.a   sub_FFF53336  ; XREF OUT: 0xFFF53336:sub_FFF53336
  FFF38B64  C361              mov.b   r1, [r6]
  FFF38B66  FB12488BF3FF      mov.l   #sub_FFF38B48, r1  ; XREF OUT: 0xFFF38B48:sub_FFF38B48
  FFF38B6C  39F0E9            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
loc_FFF38B6F:
  ; XREF IN: 0xFFF38B5C(Code_Near_Jump)
  FFF38B6F  6611              mov.l   #1, r1
  FFF38B71  3F6601            rtsd    #4, r6-r6
