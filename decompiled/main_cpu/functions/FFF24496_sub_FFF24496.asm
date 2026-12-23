; ============================================================================
; Function: sub_FFF24496
; Address:  0xFFF24496 - 0xFFF244AA (size=20 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF067D9 (sub_FFF067C5) [Code_Near_Call]
;   <- 0xFFF1B88A (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1C02C (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF2453C (sub_FFF244AA) [Code_Near_Call]
; ============================================================================

sub_FFF24496:
  ; XREF IN: 0xFFF067D9(Code_Near_Call), 0xFFF1B88A(Code_Near_Call), 0xFFF1C02C(Code_Near_Call), 0xFFF2453C(Code_Near_Call)
  FFF24496  FB5217AB0000      mov.l   #byte_AB17, r5  ; XREF OUT: 0x0000AB17:byte_AB17
  FFF2449C  F05F              bclr    #7, [r5].b
  FFF2449E  F05E              bclr    #6, [r5].b
  FFF244A0  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF244A6  3C5200            mov.b   #0, 2[r5]
  FFF244A9  02                rts
