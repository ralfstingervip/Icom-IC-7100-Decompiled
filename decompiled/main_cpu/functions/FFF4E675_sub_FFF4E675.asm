; ============================================================================
; Function: sub_FFF4E675
; Address:  0xFFF4E675 - 0xFFF4E683 (size=14 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B87A (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF4E6A8 (sub_FFF4E683) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF453E0 (sub_FFF453E0) [Code_Near_Jump]
; ============================================================================

sub_FFF4E675:
  ; XREF IN: 0xFFF1B87A(Code_Near_Call), 0xFFF4E6A8(Code_Near_Call)
  FFF4E675  6601              mov.l   #0, r1
  FFF4E677  FB4203E70000      mov.l   #byte_E703, r4  ; XREF OUT: 0x0000E703:byte_E703
  FFF4E67D  C341              mov.b   r1, [r4]
  FFF4E67F  04616DFF          bra.a   sub_FFF453E0  ; XREF OUT: 0xFFF453E0:sub_FFF453E0
