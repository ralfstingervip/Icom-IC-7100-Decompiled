; ============================================================================
; Function: sub_FFF4A2BD
; Address:  0xFFF4A2BD - 0xFFF4A2C6 (size=9 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF0994A (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF2C732 (sub_FFF2C70E) [Code_Near_Call]
;   <- 0xFFF3468B (sub_FFF3467C) [Code_Near_Call]
;   <- 0xFFF3CD5E (sub_FFF3CD5E) [Code_Near_Jump]
;   <- 0xFFF4872B (sub_FFF486BB) [Code_Near_Call]
;   <- 0xFFF4E57F (sub_FFF4E555) [Code_Near_Call]
;   <- 0xFFF4EE72 (sub_FFF4EE0F) [Code_Near_Call]
;   <- 0xFFF544DC (sub_FFF544D3) [Code_Near_Call]
; ============================================================================

sub_FFF4A2BD:
  ; XREF IN: 0xFFF0994A(Code_Near_Call), 0xFFF2C732(Code_Near_Call), 0xFFF3468B(Code_Near_Call), 0xFFF3CD5E(Code_Near_Jump), 0xFFF4872B(Code_Near_Call), 0xFFF4E57F(Code_Near_Call), 0xFFF4EE72(Code_Near_Call), 0xFFF544DC(Code_Near_Call)
  FFF4A2BD  FB5239E40000      mov.l   #byte_E439, r5  ; XREF OUT: 0x0000E439:byte_E439
  FFF4A2C3  F057              bset    #7, [r5].b
  FFF4A2C5  02                rts
