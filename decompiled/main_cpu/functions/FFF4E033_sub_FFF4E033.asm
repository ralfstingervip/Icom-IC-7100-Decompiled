; ============================================================================
; Function: sub_FFF4E033
; Address:  0xFFF4E033 - 0xFFF4E04A (size=23 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF11CAF (sub_FFF11C5D) [Code_Near_Call]
;   <- 0xFFF43B89 (sub_FFF43B83) [Code_Near_Call]
;   <- 0xFFF4FD08 (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF56D43 (sub_FFF56CE8) [Code_Near_Call]
;   <- 0xFFF58490 (sub_FFF5842A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Jump]
; ============================================================================

sub_FFF4E033:
  ; XREF IN: 0xFFF11CAF(Code_Near_Call), 0xFFF43B89(Code_Near_Call), 0xFFF4FD08(Code_Near_Call), 0xFFF56D43(Code_Near_Call), 0xFFF58490(Code_Near_Call)
  FFF4E033  FB52ADD50000      mov.l   #byte_D5AD, r5  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF4E039  5855              movu.b  [r5], r5
  FFF4E03B  FB22CED30000      mov.l   #byte_D3CE, r2  ; XREF OUT: 0x0000D3CE:byte_D3CE
  FFF4E041  751524            mul     #24h, r5 ; '$'
  FFF4E044  4B52              add     r5, r2
  FFF4E046  04279B00          bra.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
