; ============================================================================
; Function: sub_FFF79A7C
; Address:  0xFFF79A7C - 0xFFF79AA1 (size=37 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF790A0 (sub_FFF790A0) [Code_Near_Call]
;   -> 0xFFF79182 (sub_FFF79182) [Code_Near_Call]
; ============================================================================

sub_FFF79A7C:
  FFF79A7C  6E67              pushm   r6-r7
  FFF79A7E  7100CC            add     #-34h, sp, sp
  FFF79A81  EF26              mov.l   r2, r6
  FFF79A83  EF02              mov.l   sp, r2
  FFF79A85  EF17              mov.l   r1, r7
  FFF79A87  0519F6FF          bsr.a   sub_FFF790A0  ; XREF OUT: 0xFFF790A0:sub_FFF790A0
  FFF79A8B  6101              cmp     #0, r1
  FFF79A8D  2111              bne.b   loc_FFF79A9E  ; XREF OUT: 0xFFF79A9E:loc_FFF79A9E
  FFF79A8F  E46008            mov.l   [r6], 34h+var_14[sp]
  FFF79A92  E5600207          mov.l   8[r6], 34h+var_18[sp]
  FFF79A96  EF02              mov.l   sp, r2
  FFF79A98  EF71              mov.l   r7, r1
  FFF79A9A  05E8F6FF          bsr.a   sub_FFF79182  ; XREF OUT: 0xFFF79182:sub_FFF79182
loc_FFF79A9E:
  ; XREF IN: 0xFFF79A8D(Code_Near_Jump)
  FFF79A9E  3F670F            rtsd    #3Ch, r6-r7
