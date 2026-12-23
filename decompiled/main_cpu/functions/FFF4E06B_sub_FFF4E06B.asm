; ============================================================================
; Function: sub_FFF4E06B
; Address:  0xFFF4E06B - 0xFFF4E082 (size=23 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF43B93 (sub_FFF43B83) [Code_Near_Call]
;   <- 0xFFF4FD0F (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF56D4A (sub_FFF56CE8) [Code_Near_Call]
;   <- 0xFFF58478 (sub_FFF5842A) [Code_Near_Call]
;   <- 0xFFF58497 (sub_FFF5842A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Jump]
; ============================================================================

sub_FFF4E06B:
  ; XREF IN: 0xFFF43B93(Code_Near_Call), 0xFFF4FD0F(Code_Near_Call), 0xFFF56D4A(Code_Near_Call), 0xFFF58478(Code_Near_Call), 0xFFF58497(Code_Near_Call)
  FFF4E06B  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF4E071  5855              movu.b  [r5], r5
  FFF4E073  FB22D5D30000      mov.l   #byte_D3D5, r2  ; XREF OUT: 0x0000D3D5:byte_D3D5
  FFF4E079  751524            mul     #24h, r5 ; '$'
  FFF4E07C  4B52              add     r5, r2
  FFF4E07E  04EF9A00          bra.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
