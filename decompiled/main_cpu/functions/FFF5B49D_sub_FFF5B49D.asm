; ============================================================================
; Function: sub_FFF5B49D
; Address:  0xFFF5B49D - 0xFFF5B4AB (size=40 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF54F81 (sub_FFF54F6F) [Code_Near_Call]
;   <- 0xFFF55373 (sub_FFF5534F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5649F (sub_FFF5649F) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF5B49D..0xFFF5B4AB ---
sub_FFF5B49D:
  ; XREF IN: 0xFFF54F81(Code_Near_Call), 0xFFF55373(Code_Near_Call)
  FFF5B49D  EF25              mov.l   r2, r5
  FFF5B49F  7112FF            add     #-1, r1, r2
  FFF5B4A2  6603              mov.l   #0, r3
  FFF5B4A4  EF51              mov.l   r5, r1
  FFF5B4A6  5B22              movu.b  r2, r2
  FFF5B4A8  38040C            bra.w   loc_FFF5C0AC  ; XREF OUT: 0xFFF5C0AC:loc_FFF5C0AC
; --- Chunk 0xFFF5C0AC..0xFFF5C0C6 ---
loc_FFF5C0AC:
  ; XREF IN: 0xFFF5B4A8(Code_Near_Jump)
  FFF5C0AC  7100F0            add     #-10h, sp, sp
  FFF5C0AF  C303              mov.b   r3, 10h+var_10[sp]
  FFF5C0B1  3C0100            mov.b   #0, 10h+var_F[sp]
  FFF5C0B4  3C0201            mov.b   #1, 10h+var_E[sp]
  FFF5C0B7  3C0403            mov.b   #3, 10h+var_C[sp]
  FFF5C0BA  8202              mov.b   r2, 10h+var_8[sp]
  FFF5C0BC  A089              mov.l   r1, 10h+var_4[sp]
  FFF5C0BE  EF01              mov.l   sp, r1
  FFF5C0C0  05DFA3FF          bsr.a   sub_FFF5649F  ; XREF OUT: 0xFFF5649F:sub_FFF5649F
  FFF5C0C4  6704              rtsd    #4
