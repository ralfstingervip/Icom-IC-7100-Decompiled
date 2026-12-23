; ============================================================================
; Function: sub_FFF4D040
; Address:  0xFFF4D040 - 0xFFF4D069 (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3425B (sub_FFF341FC) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF4D0D7 (sub_FFF4D0D7) [Code_Near_Call]
;   -> 0xFFF4D0E1 (sub_FFF4D0E1) [Code_Near_Call]
;   -> 0xFFF4D119 (sub_FFF4D119) [Code_Near_Call]
;   -> 0xFFF4D1E1 (sub_FFF4D1E1) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
;   -> 0xFFF3EFC1 (sub_FFF3EFC1) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Jump]
; ============================================================================

sub_FFF4D040:
  ; XREF IN: 0xFFF3425B(Code_Near_Call)
  FFF4D040  6E67              pushm   r6-r7
  FFF4D042  EF16              mov.l   r1, r6
  FFF4D044  6601              mov.l   #0, r1
  FFF4D046  EF27              mov.l   r2, r7
  FFF4D048  398F00            bsr.w   sub_FFF4D0D7  ; XREF OUT: 0xFFF4D0D7:sub_FFF4D0D7
  FFF4D04B  5B61              movu.b  r6, r1
  FFF4D04D  399400            bsr.w   sub_FFF4D0E1  ; XREF OUT: 0xFFF4D0E1:sub_FFF4D0E1
  FFF4D050  5F71              movu.w  r7, r1
  FFF4D052  39C700            bsr.w   sub_FFF4D119  ; XREF OUT: 0xFFF4D119:sub_FFF4D119
  FFF4D055  398C01            bsr.w   sub_FFF4D1E1  ; XREF OUT: 0xFFF4D1E1:sub_FFF4D1E1
  FFF4D058  39D207            bsr.w   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
  FFF4D05B  05661FFF          bsr.a   sub_FFF3EFC1  ; XREF OUT: 0xFFF3EFC1:sub_FFF3EFC1
  FFF4D05F  050C9201          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF4D063  6F67              popm    r6-r7
  FFF4D065  040E2102          bra.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
