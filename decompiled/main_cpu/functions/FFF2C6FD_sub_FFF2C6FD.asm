; ============================================================================
; Function: sub_FFF2C6FD
; Address:  0xFFF2C6FD - 0xFFF2C70E (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38E7A (sub_FFF38E7A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF2C6FD:
  ; XREF IN: 0xFFF38E7A(Code_Near_Call)
  FFF2C6FD  6603              mov.l   #0, r3
  FFF2C6FF  FB22CCC6F2FF      mov.l   #sub_FFF2C6CC, r2  ; XREF OUT: 0xFFF2C6CC:sub_FFF2C6CC
  FFF2C705  EF34              mov.l   r3, r4
  FFF2C707  75414D            mov.l   #4Dh, r1 ; 'M'
  FFF2C70A  046348FE          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
