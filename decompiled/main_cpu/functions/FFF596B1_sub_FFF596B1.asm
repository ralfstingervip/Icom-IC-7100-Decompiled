; ============================================================================
; Function: sub_FFF596B1
; Address:  0xFFF596B1 - 0xFFF596E2 (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59A22 (sub_FFF599DD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF58F53 (sub_FFF58F53) [Code_Near_Call]
;   -> 0xFFF594E1 (sub_FFF594E1) [Code_Near_Call]
;   -> 0xFFF595CA (sub_FFF595CA) [Code_Near_Call]
; ============================================================================

sub_FFF596B1:
  ; XREF IN: 0xFFF59A22(Code_Near_Call)
  FFF596B1  6E69              pushm   r6-r9
  FFF596B3  5F16              movu.w  r1, r6
  FFF596B5  EF61              mov.l   r6, r1
  FFF596B7  EF29              mov.l   r2, r9
  FFF596B9  5B38              movu.b  r3, r8
  FFF596BB  5B47              movu.b  r4, r7
  FFF596BD  3996F8            bsr.w   sub_FFF58F53  ; XREF OUT: 0xFFF58F53:sub_FFF58F53
  FFF596C0  EF12              mov.l   r1, r2
  FFF596C2  4781              cmp     r8, r1
  FFF596C4  2019              beq.b   loc_FFF596DD  ; XREF OUT: 0xFFF596DD:loc_FFF596DD
  FFF596C6  EF61              mov.l   r6, r1
  FFF596C8  EF73              mov.l   r7, r3
  FFF596CA  3917FE            bsr.w   sub_FFF594E1  ; XREF OUT: 0xFFF594E1:sub_FFF594E1
  FFF596CD  FB1EFFFF00        mov.l   #byte_FFFF, r1  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF596D2  5F92              movu.w  r9, r2
  FFF596D4  EF83              mov.l   r8, r3
  FFF596D6  EF74              mov.l   r7, r4
  FFF596D8  39F2FE            bsr.w   sub_FFF595CA  ; XREF OUT: 0xFFF595CA:sub_FFF595CA
  FFF596DB  EF16              mov.l   r1, r6
loc_FFF596DD:
  ; XREF IN: 0xFFF596C4(Code_Near_Jump)
  FFF596DD  EF61              mov.l   r6, r1
  FFF596DF  3F6904            rtsd    #10h, r6-r9
