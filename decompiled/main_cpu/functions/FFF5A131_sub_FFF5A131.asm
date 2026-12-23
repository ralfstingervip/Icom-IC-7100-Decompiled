; ============================================================================
; Function: sub_FFF5A131
; Address:  0xFFF5A131 - 0xFFF5A149 (size=24 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5A38B (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A490 (sub_FFF5A396) [Code_Near_Call]
;   <- 0xFFF5A5BE (sub_FFF5A4AD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4EEE5 (sub_FFF4EEE5) [Code_Near_Call]
; ============================================================================

sub_FFF5A131:
  ; XREF IN: 0xFFF5A38B(Code_Near_Call), 0xFFF5A490(Code_Near_Call), 0xFFF5A5BE(Code_Near_Call)
  FFF5A131  60C0              sub     #0Ch, sp
  FFF5A133  C303              mov.b   r3, 0Ch+var_C[sp]
  FFF5A135  3C0100            mov.b   #0, 0Ch+var_B[sp]
  FFF5A138  F909010B01        mov.w   #10Bh, 0Ch+var_A[sp]
  FFF5A13D  8102              mov.b   r2, 0Ch+var_8[sp]
  FFF5A13F  A081              mov.l   r1, 0Ch+var_4[sp]
  FFF5A141  EF01              mov.l   sp, r1
  FFF5A143  05A24DFF          bsr.a   sub_FFF4EEE5  ; XREF OUT: 0xFFF4EEE5:sub_FFF4EEE5
  FFF5A147  6703              rtsd    #3
