; ============================================================================
; Function: sub_FFF5A161
; Address:  0xFFF5A161 - 0xFFF5A179 (size=24 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF59F2E (sub_FFF59EF6) [Code_Near_Call]
;   <- 0xFFF5A321 (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A33E (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A352 (sub_FFF5A21E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4EEE5 (sub_FFF4EEE5) [Code_Near_Call]
; ============================================================================

sub_FFF5A161:
  ; XREF IN: 0xFFF59F2E(Code_Near_Call), 0xFFF5A321(Code_Near_Call), 0xFFF5A33E(Code_Near_Call), 0xFFF5A352(Code_Near_Call)
  FFF5A161  60C0              sub     #0Ch, sp
  FFF5A163  C304              mov.b   r4, 0Ch+var_C[sp]
  FFF5A165  3C0100            mov.b   #0, 0Ch+var_B[sp]
  FFF5A168  3C0201            mov.b   #1, 0Ch+var_A[sp]
  FFF5A16B  808B              mov.b   r3, 0Ch+var_9[sp]
  FFF5A16D  8102              mov.b   r2, 0Ch+var_8[sp]
  FFF5A16F  A081              mov.l   r1, 0Ch+var_4[sp]
  FFF5A171  EF01              mov.l   sp, r1
  FFF5A173  05724DFF          bsr.a   sub_FFF4EEE5  ; XREF OUT: 0xFFF4EEE5:sub_FFF4EEE5
  FFF5A177  6703              rtsd    #3
