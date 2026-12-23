; ============================================================================
; Function: sub_FFF648A2
; Address:  0xFFF648A2 - 0xFFF648E4 (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64720 (sub_FFF646A8) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF643D1 (sub_FFF643D1) [Code_Near_Call]
; ============================================================================

sub_FFF648A2:
  ; XREF IN: 0xFFF64720(Code_Near_Call)
  FFF648A2  6E67              pushm   r6-r7
  FFF648A4  FB4238190000      mov.l   #byte_1938, r4  ; XREF OUT: 0x00001938:byte_1938
  FFF648AA  EF26              mov.l   r2, r6
  FFF648AC  EC42              mov.l   [r4], r2
  FFF648AE  EF37              mov.l   r3, r7
  FFF648B0  3921FB            bsr.w   sub_FFF643D1  ; XREF OUT: 0xFFF643D1:sub_FFF643D1
  FFF648B3  C361              mov.b   r1, [r6]
  FFF648B5  6101              cmp     #0, r1
  FFF648B7  2127              bne.b   loc_FFF648DE  ; XREF OUT: 0xFFF648DE:loc_FFF648DE
  FFF648B9  FB4238190000      mov.l   #byte_1938, r4  ; XREF OUT: 0x00001938:byte_1938
  FFF648BF  EC44              mov.l   [r4], r4
  FFF648C1  FB5234190000      mov.l   #byte_1934, r5  ; XREF OUT: 0x00001934:byte_1934
  FFF648C7  068054            sub     [r5].l, r4
  FFF648CA  FB523C190000      mov.l   #byte_193C, r5  ; XREF OUT: 0x0000193C:byte_193C
  FFF648D0  E354              mov.l   r4, [r5]
  FFF648D2  FB42BE180100      mov.l   #byte_118BE, r4  ; XREF OUT: 0x000118BE:byte_118BE
  FFF648D8  F84400            mov.b   #0, [r4]
  FFF648DB  3F6702            rtsd    #8, r6-r7
loc_FFF648DE:
  ; XREF IN: 0xFFF648B7(Code_Near_Jump)
  FFF648DE  F87401            mov.b   #1, [r7]
  FFF648E1  3F6702            rtsd    #8, r6-r7
