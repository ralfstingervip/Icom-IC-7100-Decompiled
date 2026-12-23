; ============================================================================
; Function: sub_FFF2BE08
; Address:  0xFFF2BE08 - 0xFFF2BE21 (size=25 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF081E2 (sub_FFF081D0) [Code_Near_Call]
;   <- 0xFFF085E5 (sub_FFF0855F) [Code_Near_Call]
;   <- 0xFFF0875D (sub_FFF0871A) [Code_Near_Call]
;   <- 0xFFF0997E (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0A0E9 (sub_FFF0A0CE) [Code_Near_Call]
;   <- 0xFFF2C867 (sub_FFF2C84E) [Code_Near_Call]
;   <- 0xFFF2C8FE (sub_FFF2C8DA) [Code_Near_Jump]
;   <- 0xFFF2C933 (sub_FFF2C904) [Code_Near_Call]
;   <- 0xFFF2CACC (sub_FFF2CAB4) [Code_Near_Jump]
;   <- 0xFFF2E54E (sub_FFF38DB3) [Code_Near_Call]
;   <- 0xFFF341B4 (sub_FFF341A0) [Code_Near_Call]
; ============================================================================

sub_FFF2BE08:
  ; XREF IN: 0xFFF081E2(Code_Near_Call), 0xFFF085E5(Code_Near_Call), 0xFFF0875D(Code_Near_Call), 0xFFF0997E(Code_Near_Call), 0xFFF0A0E9(Code_Near_Call), 0xFFF2C867(Code_Near_Call), 0xFFF2C8FE(Code_Near_Jump), 0xFFF2C933(Code_Near_Call), ... (+3)
  FFF2BE08  5F11              movu.w  r1, r1
  FFF2BE0A  FB52301DF8FF      mov.l   #byte_FFF81D30, r5; BE32 fn -> 0xFFF3CB75  ; XREF OUT: 0xFFF81D30:byte_FFF81D30
  FFF2BE10  6C51              shll    #5, r1
  FFF2BE12  4B15              add     r1, r5
  FFF2BE14  EC54              mov.l   [r5], r4
  FFF2BE16  7F14              jsr     r4
  FFF2BE18  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2BE1E  F054              bset    #4, [r5].b
  FFF2BE20  02                rts
