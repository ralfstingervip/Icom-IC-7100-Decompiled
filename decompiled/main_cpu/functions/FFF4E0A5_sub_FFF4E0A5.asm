; ============================================================================
; Function: sub_FFF4E0A5
; Address:  0xFFF4E0A5 - 0xFFF4E0BC (size=23 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF43B9D (sub_FFF43B83) [Code_Near_Jump]
;   <- 0xFFF4FD16 (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF56D51 (sub_FFF56CE8) [Code_Near_Call]
;   <- 0xFFF5849E (sub_FFF5842A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Jump]
; ============================================================================

sub_FFF4E0A5:
  ; XREF IN: 0xFFF43B9D(Code_Near_Jump), 0xFFF4FD16(Code_Near_Call), 0xFFF56D51(Code_Near_Call), 0xFFF5849E(Code_Near_Call)
  FFF4E0A5  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF4E0AB  5855              movu.b  [r5], r5
  FFF4E0AD  FB22DCD30000      mov.l   #byte_D3DC, r2  ; XREF OUT: 0x0000D3DC:byte_D3DC
  FFF4E0B3  751524            mul     #24h, r5 ; '$'
  FFF4E0B6  4B52              add     r5, r2
  FFF4E0B8  04B59A00          bra.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
