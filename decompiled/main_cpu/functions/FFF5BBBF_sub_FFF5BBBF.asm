; ============================================================================
; Function: sub_FFF5BBBF
; Address:  0xFFF5BBBF - 0xFFF5BBC8 (size=35 bytes, chunks=2)
; Callers (7):
;   <- 0xFFF30ECB (sub_FFF30DE9) [Code_Near_Call]
;   <- 0xFFF31773 (sub_FFF316AD) [Code_Near_Call]
;   <- 0xFFF3B375 (sub_FFF3B345) [Code_Near_Call]
;   <- 0xFFF55104 (sub_FFF550BC) [Code_Near_Call]
;   <- 0xFFF55A71 (sub_FFF55A13) [Code_Near_Call]
;   <- 0xFFF55D27 (sub_FFF55D02) [Code_Near_Jump]
;   <- 0xFFF55D5F (sub_FFF55D37) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5649F (sub_FFF5649F) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF5BBBF..0xFFF5BBC8 ---
sub_FFF5BBBF:
  ; XREF IN: 0xFFF30ECB(Code_Near_Call), 0xFFF31773(Code_Near_Call), 0xFFF3B375(Code_Near_Call), 0xFFF55104(Code_Near_Call), 0xFFF55A71(Code_Near_Call), 0xFFF55D27(Code_Near_Jump), 0xFFF55D5F(Code_Near_Call)
  FFF5BBBF  6012              sub     #1, r2
  FFF5BBC1  6603              mov.l   #0, r3
  FFF5BBC3  5B22              movu.b  r2, r2
  FFF5BBC5  38CD04            bra.w   loc_FFF5C092  ; XREF OUT: 0xFFF5C092:loc_FFF5C092
; --- Chunk 0xFFF5C092..0xFFF5C0AC ---
loc_FFF5C092:
  ; XREF IN: 0xFFF5BBC5(Code_Near_Jump)
  FFF5C092  7100F0            add     #-10h, sp, sp
  FFF5C095  6605              mov.l   #0, r5
  FFF5C097  C303              mov.b   r3, 10h+var_10[sp]
  FFF5C099  800D              mov.b   r5, 10h+var_F[sp]
  FFF5C09B  8085              mov.b   r5, 10h+var_E[sp]
  FFF5C09D  3C0403            mov.b   #3, 10h+var_C[sp]
  FFF5C0A0  8202              mov.b   r2, 10h+var_8[sp]
  FFF5C0A2  A089              mov.l   r1, 10h+var_4[sp]
  FFF5C0A4  EF01              mov.l   sp, r1
  FFF5C0A6  05F9A3FF          bsr.a   sub_FFF5649F  ; XREF OUT: 0xFFF5649F:sub_FFF5649F
  FFF5C0AA  6704              rtsd    #4
