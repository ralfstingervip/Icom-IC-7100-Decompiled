; ============================================================================
; Function: sub_FFF6C232
; Address:  0xFFF6C232 - 0xFFF6C24B (size=25 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6C704 (sub_FFF6C663) [Code_Near_Call]
;   <- 0xFFF6C823 (sub_FFF6C663) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6C1C0 (sub_FFF6C1C0) [Code_Near_Call]
;   -> 0xFFF6C205 (sub_FFF6C205) [Code_Near_Call]
; ============================================================================

sub_FFF6C232:
  ; XREF IN: 0xFFF6C704(Code_Near_Call), 0xFFF6C823(Code_Near_Call)
  FFF6C232  6E67              pushm   r6-r7
  FFF6C234  5B33              movu.b  r3, r3
  FFF6C236  EF16              mov.l   r1, r6
  FFF6C238  3988FF            bsr.w   sub_FFF6C1C0  ; XREF OUT: 0xFFF6C1C0:sub_FFF6C1C0
  FFF6C23B  EF17              mov.l   r1, r7
  FFF6C23D  EF13              mov.l   r1, r3
  FFF6C23F  EF62              mov.l   r6, r2
  FFF6C241  EF61              mov.l   r6, r1
  FFF6C243  39C2FF            bsr.w   sub_FFF6C205  ; XREF OUT: 0xFFF6C205:sub_FFF6C205
  FFF6C246  EF71              mov.l   r7, r1
  FFF6C248  3F6702            rtsd    #8, r6-r7
