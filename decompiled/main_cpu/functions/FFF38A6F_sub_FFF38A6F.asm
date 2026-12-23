; ============================================================================
; Function: sub_FFF38A6F
; Address:  0xFFF38A6F - 0xFFF38A96 (size=39 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF522DE (sub_FFF522DE) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38A6F:
  ; XREF IN: 0xFFF80C4C(Data_Offset)
  FFF38A6F  7EA6              push.l  r6
  FFF38A71  EF16              mov.l   r1, r6
  FFF38A73  056B9801          bsr.a   sub_FFF522DE  ; XREF OUT: 0xFFF522DE:sub_FFF522DE
  FFF38A77  6101              cmp     #0, r1
  FFF38A79  210F              bne.b   loc_FFF38A88  ; XREF OUT: 0xFFF38A88:loc_FFF38A88
  FFF38A7B  FB125B8AF3FF      mov.l   #sub_FFF38A5B, r1  ; XREF OUT: 0xFFF38A5B:sub_FFF38A5B
  FFF38A81  39DBEA            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38A84  F86401            mov.b   #1, [r6]
  FFF38A87  0A                bra.s   loc_FFF38A91  ; XREF OUT: 0xFFF38A91:loc_FFF38A91
loc_FFF38A88:
  ; XREF IN: 0xFFF38A79(Code_Near_Jump)
  FFF38A88  FB126B8AF3FF      mov.l   #sub_FFF38A6B, r1  ; XREF OUT: 0xFFF38A6B:sub_FFF38A6B
  FFF38A8E  39CEEA            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
loc_FFF38A91:
  ; XREF IN: 0xFFF38A87(Code_Near_Jump)
  FFF38A91  6611              mov.l   #1, r1
  FFF38A93  3F6601            rtsd    #4, r6-r6
