; ============================================================================
; Function: sub_FFF79A5C
; Address:  0xFFF79A5C - 0xFFF79A7C (size=32 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF790A0 (sub_FFF790A0) [Code_Near_Call]
;   -> 0xFFF79182 (sub_FFF79182) [Code_Near_Call]
; ============================================================================

sub_FFF79A5C:
  FFF79A5C  6E67              pushm   r6-r7
  FFF79A5E  7100CC            add     #-34h, sp, sp
  FFF79A61  EF27              mov.l   r2, r7
  FFF79A63  EF02              mov.l   sp, r2
  FFF79A65  EF16              mov.l   r1, r6
  FFF79A67  0539F6FF          bsr.a   sub_FFF790A0  ; XREF OUT: 0xFFF790A0:sub_FFF790A0
  FFF79A6B  6101              cmp     #0, r1
  FFF79A6D  210C              bne.b   loc_FFF79A79  ; XREF OUT: 0xFFF79A79:loc_FFF79A79
  FFF79A6F  A107              mov.l   r7, 34h+var_24[sp]
  FFF79A71  EF02              mov.l   sp, r2
  FFF79A73  EF61              mov.l   r6, r1
  FFF79A75  050DF7FF          bsr.a   sub_FFF79182  ; XREF OUT: 0xFFF79182:sub_FFF79182
loc_FFF79A79:
  ; XREF IN: 0xFFF79A6D(Code_Near_Jump)
  FFF79A79  3F670F            rtsd    #3Ch, r6-r7
