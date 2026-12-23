; ============================================================================
; Function: sub_FFF389A3
; Address:  0xFFF389A3 - 0xFFF389C1 (size=30 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF511AB (sub_FFF511AB) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF389A3:
  ; XREF IN: 0xFFF80B5C(Data_Offset)
  FFF389A3  7EA6              push.l  r6
  FFF389A5  EF16              mov.l   r1, r6
  FFF389A7  6601              mov.l   #0, r1
  FFF389A9  05028801          bsr.a   sub_FFF511AB  ; XREF OUT: 0xFFF511AB:sub_FFF511AB
  FFF389AD  6101              cmp     #0, r1
  FFF389AF  1C                bne.s   loc_FFF389B3  ; XREF OUT: 0xFFF389B3:loc_FFF389B3
  FFF389B0  F86401            mov.b   #1, [r6]
loc_FFF389B3:
  ; XREF IN: 0xFFF389AF(Code_Near_Jump)
  FFF389B3  FB129689F3FF      mov.l   #sub_FFF38996, r1  ; XREF OUT: 0xFFF38996:sub_FFF38996
  FFF389B9  39A3EB            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF389BC  6611              mov.l   #1, r1
  FFF389BE  3F6601            rtsd    #4, r6-r6
