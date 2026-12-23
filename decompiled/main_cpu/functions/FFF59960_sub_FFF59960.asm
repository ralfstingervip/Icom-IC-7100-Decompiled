; ============================================================================
; Function: sub_FFF59960
; Address:  0xFFF59960 - 0xFFF599DD (size=125 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D111 (sub_FFF4D105) [Code_Near_Jump]
;   <- 0xFFF4D238 (sub_FFF4D234) [Code_Near_Jump]
; Callees (4):
;   -> 0xFFF58F90 (sub_FFF58F90) [Code_Near_Call]
;   -> 0xFFF58D4D (sub_FFF58D4D) [Code_Near_Call]
;   -> 0xFFF58C82 (sub_FFF58C82) [Code_Near_Call]
;   -> 0xFFF58D65 (sub_FFF58D65) [Code_Near_Call]
; ============================================================================

sub_FFF59960:
  ; XREF IN: 0xFFF4D111(Code_Near_Jump), 0xFFF4D238(Code_Near_Jump)
  FFF59960  6E69              pushm   r6-r9
  FFF59962  5B11              movu.b  r1, r1
  FFF59964  FB52A1CE0000      mov.l   #byte_CEA1, r5  ; XREF OUT: 0x0000CEA1:byte_CEA1
  FFF5996A  FED156            movu.w  [r1, r5], r6
  FFF5996D  FB426C430000      mov.l   #byte_436C, r4  ; XREF OUT: 0x0000436C:byte_436C
  FFF59973  EF27              mov.l   r2, r7
  FFF59975  FB9EFFFF00        mov.l   #byte_FFFF, r9  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF5997A  06C446            cmp     [r4].uw, r6
  FFF5997D  285B              bge.b   loc_FFF599D8  ; XREF OUT: 0xFFF599D8:loc_FFF599D8
  FFF5997F  3911F6            bsr.w   sub_FFF58F90  ; XREF OUT: 0xFFF58F90:sub_FFF58F90
  FFF59982  FF2816            add     r1, r6, r8
  FFF59985  5B77              movu.b  r7, r7
  FFF59987  6018              sub     #1, r8
  FFF59989  6107              cmp     #0, r7
  FFF5998B  204D              beq.b   loc_FFF599D8  ; XREF OUT: 0xFFF599D8:loc_FFF599D8
  FFF5998D  6117              cmp     #1, r7
  FFF5998F  17                beq.s   loc_FFF59996  ; XREF OUT: 0xFFF59996:loc_FFF59996
  FFF59990  6127              cmp     #2, r7
  FFF59992  2017              beq.b   loc_FFF599A9  ; XREF OUT: 0xFFF599A9:loc_FFF599A9
  FFF59994  2E30              bra.b   loc_FFF599C4  ; XREF OUT: 0xFFF599C4:loc_FFF599C4
loc_FFF59996:
  ; XREF IN: 0xFFF5998F(Code_Near_Jump), 0xFFF599A7(Code_Near_Jump)
  FFF59996  5F88              movu.w  r8, r8
  FFF59998  4768              cmp     r6, r8
  FFF5999A  293E              blt.b   loc_FFF599D8  ; XREF OUT: 0xFFF599D8:loc_FFF599D8
  FFF5999C  EF81              mov.l   r8, r1
  FFF5999E  39AFF3            bsr.w   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF599A1  6101              cmp     #0, r1
  FFF599A3  2133              bne.b   loc_FFF599D6  ; XREF OUT: 0xFFF599D6:loc_FFF599D6
  FFF599A5  6018              sub     #1, r8
  FFF599A7  2EEF              bra.b   loc_FFF59996  ; XREF OUT: 0xFFF59996:loc_FFF59996
loc_FFF599A9:
  ; XREF IN: 0xFFF59992(Code_Near_Jump), 0xFFF599C2(Code_Near_Jump)
  FFF599A9  5F88              movu.w  r8, r8
  FFF599AB  4768              cmp     r6, r8
  FFF599AD  292B              blt.b   loc_FFF599D8  ; XREF OUT: 0xFFF599D8:loc_FFF599D8
  FFF599AF  EF81              mov.l   r8, r1
  FFF599B1  39D1F2            bsr.w   sub_FFF58C82  ; XREF OUT: 0xFFF58C82:sub_FFF58C82
  FFF599B4  6101              cmp     #0, r1
  FFF599B6  12                beq.s   loc_FFF599C0  ; XREF OUT: 0xFFF599C0:loc_FFF599C0
  FFF599B7  EF81              mov.l   r8, r1
  FFF599B9  3994F3            bsr.w   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF599BC  6101              cmp     #0, r1
  FFF599BE  2118              bne.b   loc_FFF599D6  ; XREF OUT: 0xFFF599D6:loc_FFF599D6
loc_FFF599C0:
  ; XREF IN: 0xFFF599B6(Code_Near_Jump)
  FFF599C0  6018              sub     #1, r8
  FFF599C2  2EE7              bra.b   loc_FFF599A9  ; XREF OUT: 0xFFF599A9:loc_FFF599A9
loc_FFF599C4:
  ; XREF IN: 0xFFF59994(Code_Near_Jump), 0xFFF599D4(Code_Near_Jump)
  FFF599C4  5F88              movu.w  r8, r8
  FFF599C6  4768              cmp     r6, r8
  FFF599C8  2910              blt.b   loc_FFF599D8  ; XREF OUT: 0xFFF599D8:loc_FFF599D8
  FFF599CA  EF81              mov.l   r8, r1
  FFF599CC  3999F3            bsr.w   sub_FFF58D65  ; XREF OUT: 0xFFF58D65:sub_FFF58D65
  FFF599CF  6101              cmp     #0, r1
  FFF599D1  1D                bne.s   loc_FFF599D6  ; XREF OUT: 0xFFF599D6:loc_FFF599D6
  FFF599D2  6018              sub     #1, r8
  FFF599D4  2EF0              bra.b   loc_FFF599C4  ; XREF OUT: 0xFFF599C4:loc_FFF599C4
loc_FFF599D6:
  ; XREF IN: 0xFFF599A3(Code_Near_Jump), 0xFFF599BE(Code_Near_Jump), 0xFFF599D1(Code_Near_Jump)
  FFF599D6  EF89              mov.l   r8, r9
loc_FFF599D8:
  ; XREF IN: 0xFFF5997D(Code_Near_Jump), 0xFFF5998B(Code_Near_Jump), 0xFFF5999A(Code_Near_Jump), 0xFFF599AD(Code_Near_Jump), 0xFFF599C8(Code_Near_Jump)
  FFF599D8  5F91              movu.w  r9, r1
  FFF599DA  3F6904            rtsd    #10h, r6-r9
