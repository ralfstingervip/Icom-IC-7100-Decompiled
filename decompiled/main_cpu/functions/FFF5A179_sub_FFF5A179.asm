; ============================================================================
; Function: sub_FFF5A179
; Address:  0xFFF5A179 - 0xFFF5A199 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59FF9 (sub_FFF59FCD) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5A0B5 (sub_FFF5A0B5) [Code_Near_Call]
;   -> 0xFFF5A149 (sub_FFF5A149) [Code_Near_Jump]
; ============================================================================

sub_FFF5A179:
  ; XREF IN: 0xFFF59FF9(Code_Near_Call)
  FFF5A179  6E69              pushm   r6-r9
  FFF5A17B  5B37              movu.b  r3, r7
  FFF5A17D  5B46              movu.b  r4, r6
  FFF5A17F  EF28              mov.l   r2, r8
  FFF5A181  EF19              mov.l   r1, r9
  FFF5A183  EF71              mov.l   r7, r1
  FFF5A185  EF62              mov.l   r6, r2
  FFF5A187  392EFF            bsr.w   sub_FFF5A0B5  ; XREF OUT: 0xFFF5A0B5:sub_FFF5A0B5
  FFF5A18A  C381              mov.b   r1, [r8]
  FFF5A18C  7543FF            mov.l   #-1, r3
  FFF5A18F  EF91              mov.l   r9, r1
  FFF5A191  EF72              mov.l   r7, r2
  FFF5A193  EF64              mov.l   r6, r4
  FFF5A195  6F69              popm    r6-r9
  FFF5A197  2EB2              bra.b   sub_FFF5A149  ; XREF OUT: 0xFFF5A149:sub_FFF5A149
