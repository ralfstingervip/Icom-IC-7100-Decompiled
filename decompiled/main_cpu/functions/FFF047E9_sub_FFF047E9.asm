; ============================================================================
; Function: sub_FFF047E9
; Address:  0xFFF047E9 - 0xFFF047FC (size=19 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF03CDC (sub_FFF039D9) [Code_Near_Jump]
;   <- 0xFFF03DD5 (sub_FFF03D18) [Code_Near_Call]
;   <- 0xFFF03E69 (sub_FFF03E32) [Code_Near_Call]
;   <- 0xFFF04196 (sub_FFF04093) [Code_Near_Call]
;   <- 0xFFF044B0 (sub_FFF0439E) [Code_Near_Call]
;   <- 0xFFF0460B (sub_FFF04503) [Code_Near_Call]
;   <- 0xFFF0468F (sub_FFF04637) [Code_Near_Call]
;   <- 0xFFF0471C (sub_FFF046B2) [Code_Near_Call]
; ============================================================================

sub_FFF047E9:
  ; XREF IN: 0xFFF03CDC(Code_Near_Jump), 0xFFF03DD5(Code_Near_Call), 0xFFF03E69(Code_Near_Call), 0xFFF04196(Code_Near_Call), 0xFFF044B0(Code_Near_Call), 0xFFF0460B(Code_Near_Call), 0xFFF0468F(Code_Near_Call), 0xFFF0471C(Code_Near_Call)
  FFF047E9  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF047EF  FB52EA360000      mov.l   #byte_36EA, r5  ; XREF OUT: 0x000036EA:byte_36EA
  FFF047F5  3C4801            mov.b   #1, 8[r4]
  FFF047F8  3D5200            mov.w   #0, 4[r5]
  FFF047FB  02                rts
