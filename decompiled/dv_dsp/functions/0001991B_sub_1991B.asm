; ============================================================================
; Function: sub_1991B
; Address:  0x0001991B - 0x00019963 (size=72 bytes, chunks=1)
; Callers (10):
;   <- 0x00011FAC (sub_11F4C) [Code_Near_Call]
;   <- 0x00011FC3 (sub_11F4C) [Code_Near_Call]
;   <- 0x00011FD4 (sub_11F4C) [Code_Near_Call]
;   <- 0x00011FE3 (sub_11F4C) [Code_Near_Call]
;   <- 0x00011FEF (sub_11F4C) [Code_Near_Call]
;   <- 0x0001201E (sub_11F4C) [Code_Near_Call]
;   <- 0x00012052 (sub_11F4C) [Code_Near_Call]
;   <- 0x00012078 (sub_11F4C) [Code_Near_Call]
;   <- 0x00012786 (sub_12737) [Code_Near_Call]
;   <- 0x00012C1F (sub_12B3D) [Code_Near_Call]
; Callees (1):
;   -> 0x00019770 (sub_19770) [Code_Near_Call]
; ============================================================================

sub_1991B:
  ; XREF IN: 0x00011FAC(Code_Near_Call), 0x00011FC3(Code_Near_Call), 0x00011FD4(Code_Near_Call), 0x00011FE3(Code_Near_Call), 0x00011FEF(Code_Near_Call), 0x0001201E(Code_Near_Call), 0x00012052(Code_Near_Call), 0x00012078(Code_Near_Call), ... (+2)
  0001991B  1A0021            or      #0, AC1, AC2
  0001991E  5166              || psh T2
  00019920  2C02              xor     AC0, AC2
  00019922  3D06              || mov #0, T2
  00019924  7A7FFF0A          mov     #7FFFh << #16, AC0
  00019928  9E81              xccpart AC1 == #0
  0001992A  3C16              mov     #1, T2
  0001992C  9EA2              xccpart AC2 < #0
  0001992E  7EFFFF00          or      #0FFFFh, AC0, AC0
  00019932  9E81              xccpart AC1 == #0
  00019934  040128            bcc     loc_1995F, AC1 == #0  ; XREF OUT: 0x0001995F:loc_1995F
  00019937  7A80002A          mov     #-8000h << #16, AC2
  0001993B  120020            cmp     AC0 == AC2, TC1
  0001993E  3200              abs     AC0
  00019940  7A80000A          mov     #-8000h << #16, AC0
  00019944  9EE4              xccpart TC1
  00019946  121020            cmp     AC1 == AC2, TC1
  00019949  3211              abs     AC1
  0001994B  7A80001A          mov     #-8000h << #16, AC1
  0001994F  9EE4              xccpart TC1
  00019951  6C019770          call    sub_19770  ; XREF OUT: 0x00019770:sub_19770
  00019955  1A0010            or      #0, AC0, AC1
  00019958  3400              neg     AC0
  0001995A  1A0001            or      #0, AC1, AC0
  0001995D  9E86              xccpart T2 == #0
loc_1995F:
  ; XREF IN: 0x00019934(Code_Near_Jump)
  0001995F  5062              pop     T2
  00019961  4804              ret
