; ============================================================================
; Function: sub_FFF0736E
; Address:  0xFFF0736E - 0xFFF0738E (size=32 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF09CED (sub_FFF09CC7) [Code_Near_Call]
;   <- 0xFFF09D4C (sub_FFF09D0F) [Code_Near_Call]
;   <- 0xFFF09DC0 (sub_FFF09D8E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0735C (sub_FFF0735C) [Code_Near_Call]
; ============================================================================

sub_FFF0736E:
  ; XREF IN: 0xFFF09CED(Code_Near_Call), 0xFFF09D4C(Code_Near_Call), 0xFFF09DC0(Code_Near_Call)
  FFF0736E  6E67              pushm   r6-r7
  FFF07370  C5210202          mov.b   2[r2], 2[r1]
  FFF07374  5B37              movu.b  r3, r7
  FFF07376  EF73              mov.l   r7, r3
  FFF07378  EF16              mov.l   r1, r6
  FFF0737A  39E2FF            bsr.w   sub_FFF0735C  ; XREF OUT: 0xFFF0735C:sub_FFF0735C
  FFF0737D  6137              cmp     #3, r7
  FFF0737F  280C              bge.b   loc_FFF0738B  ; XREF OUT: 0xFFF0738B:loc_FFF0738B
  FFF07381  C5660102          mov.b   1[r6], 2[r6]
  FFF07385  C46601            mov.b   [r6], 1[r6]
  FFF07388  F86400            mov.b   #0, [r6]
loc_FFF0738B:
  ; XREF IN: 0xFFF0737F(Code_Near_Jump)
  FFF0738B  3F6702            rtsd    #8, r6-r7
