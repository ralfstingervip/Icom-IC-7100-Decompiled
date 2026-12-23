; ============================================================================
; Function: sub_FFF483D9
; Address:  0xFFF483D9 - 0xFFF4840B (size=50 bytes, chunks=1)
; Callers (19):
;   <- 0xFFF48159 (sub_FFF48131) [Code_Near_Call]
;   <- 0xFFF481D9 (sub_FFF48131) [Code_Near_Call]
;   <- 0xFFF4828C (sub_FFF48264) [Code_Near_Call]
;   <- 0xFFF48340 (sub_FFF48264) [Code_Near_Call]
;   <- 0xFFF48413 (sub_FFF4840B) [Code_Near_Call]
;   <- 0xFFF484D1 (sub_FFF4846B) [Code_Near_Call]
;   <- 0xFFF48502 (sub_FFF484EA) [Code_Near_Call]
;   <- 0xFFF4856F (sub_FFF48551) [Code_Near_Call]
;   <- 0xFFF4857D (sub_FFF48551) [Code_Near_Call]
;   <- 0xFFF4858B (sub_FFF48551) [Code_Near_Call]
;   <- 0xFFF49DC7 (sub_FFF49D8A) [Code_Near_Call]
;   <- 0xFFF49DD5 (sub_FFF49D8A) [Code_Near_Call]
;   <- 0xFFF49E65 (sub_FFF49E23) [Code_Near_Call]
;   <- 0xFFF49E73 (sub_FFF49E23) [Code_Near_Call]
;   <- 0xFFF4A73D (sub_FFF4A6F7) [Code_Near_Call]
;   <- 0xFFF4A81E (sub_FFF4A7D6) [Code_Near_Call]
;   <- 0xFFF4A987 (sub_FFF4A938) [Code_Near_Call]
;   <- 0xFFF4AAC8 (sub_FFF4AA7D) [Code_Near_Call]
;   <- 0xFFF4AB7B (sub_FFF4AB39) [Code_Near_Call]
; ============================================================================

sub_FFF483D9:
  ; XREF IN: 0xFFF48159(Code_Near_Call), 0xFFF481D9(Code_Near_Call), 0xFFF4828C(Code_Near_Call), 0xFFF48340(Code_Near_Call), 0xFFF48413(Code_Near_Call), 0xFFF484D1(Code_Near_Call), 0xFFF48502(Code_Near_Call), 0xFFF4856F(Code_Near_Call), ... (+11)
  FFF483D9  660F              mov.l   #0, r15
  FFF483DB  EFF4              mov.l   r15, r4
  FFF483DD  5B22              movu.b  r2, r2
  FFF483DF  5B33              movu.b  r3, r3
loc_FFF483E1:
  ; XREF IN: 0xFFF48404(Code_Near_Jump)
  FFF483E1  4724              cmp     r2, r4
  FFF483E3  2825              bge.b   loc_FFF48408  ; XREF OUT: 0xFFF48408:loc_FFF48408
  FFF483E5  FD3815            movu.b  [r1+], r5
  FFF483E8  755530            cmp     #30h, r5 ; '0'
  FFF483EB  2907              blt.b   loc_FFF483F2  ; XREF OUT: 0xFFF483F2:loc_FFF483F2
  FFF483ED  755539            cmp     #39h, r5 ; '9'
  FFF483F0  2B12              ble.b   loc_FFF48402  ; XREF OUT: 0xFFF48402:loc_FFF48402
loc_FFF483F2:
  ; XREF IN: 0xFFF483EB(Code_Near_Jump)
  FFF483F2  6113              cmp     #1, r3
  FFF483F4  2306              bltu.b  loc_FFF483FA  ; XREF OUT: 0xFFF483FA:loc_FFF483FA
  FFF483F6  75552E            cmp     #2Eh, r5 ; '.'
  FFF483F9  11                beq.s   loc_FFF48402  ; XREF OUT: 0xFFF48402:loc_FFF48402
loc_FFF483FA:
  ; XREF IN: 0xFFF483F4(Code_Near_Jump)
  FFF483FA  6123              cmp     #2, r3
  FFF483FC  230A              bltu.b  loc_FFF48406  ; XREF OUT: 0xFFF48406:loc_FFF48406
  FFF483FE  75552D            cmp     #2Dh, r5 ; '-'
  FFF48401  1D                bne.s   loc_FFF48406  ; XREF OUT: 0xFFF48406:loc_FFF48406
loc_FFF48402:
  ; XREF IN: 0xFFF483F0(Code_Near_Jump), 0xFFF483F9(Code_Near_Jump)
  FFF48402  6214              add     #1, r4
  FFF48404  2EDD              bra.b   loc_FFF483E1  ; XREF OUT: 0xFFF483E1:loc_FFF483E1
loc_FFF48406:
  ; XREF IN: 0xFFF483FC(Code_Near_Jump), 0xFFF48401(Code_Near_Jump)
  FFF48406  661F              mov.l   #1, r15
loc_FFF48408:
  ; XREF IN: 0xFFF483E3(Code_Near_Jump)
  FFF48408  EFF1              mov.l   r15, r1
  FFF4840A  02                rts
