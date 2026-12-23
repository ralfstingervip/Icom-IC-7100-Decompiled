; ============================================================================
; Function: sub_FFF15DD7
; Address:  0xFFF15DD7 - 0xFFF15E38 (size=97 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF160A6 (sub_FFF160A6) [Code_Near_Call]
;   <- 0xFFF23D64 (sub_FFF23D59) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1B3E2 (sub_FFF1B3E2) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
; ============================================================================

sub_FFF15DD7:
  ; XREF IN: 0xFFF160A6(Code_Near_Call), 0xFFF23D64(Code_Near_Call)
  FFF15DD7  6E69              pushm   r6-r9
  FFF15DD9  FB92E0050000      mov.l   #byte_5E0, r9  ; XREF OUT: 0x000005E0:byte_5E0
  FFF15DDF  599505            movu.b  5[r9], r5
  FFF15DE2  EC97              mov.l   [r9], r7
  FFF15DE4  6611              mov.l   #1, r1
  FFF15DE6  FF2857            add     r5, r7, r8
  FFF15DE9  6606              mov.l   #0, r6
  FFF15DEB  6115              cmp     #1, r5
  FFF15DED  291F              blt.b   loc_FFF15E0C  ; XREF OUT: 0xFFF15E0C:loc_FFF15E0C
loc_FFF15DEF:
  ; XREF IN: 0xFFF15E2F(Code_Near_Jump), 0xFFF15E33(Code_Near_Jump)
  FFF15DEF  EF71              mov.l   r7, r1
  FFF15DF1  05F15500          bsr.a   sub_FFF1B3E2  ; XREF OUT: 0xFFF1B3E2:sub_FFF1B3E2
  FFF15DF5  4787              cmp     r8, r7
  FFF15DF7  2131              bne.b   loc_FFF15E28  ; XREF OUT: 0xFFF15E28:loc_FFF15E28
  FFF15DF9  6116              cmp     #1, r6
  FFF15DFB  1F                bne.s   loc_FFF15E02  ; XREF OUT: 0xFFF15E02:loc_FFF15E02
  FFF15DFC  599505            movu.b  5[r9], r5
  FFF15DFF  6025              sub     #2, r5
  FFF15E01  0E                bra.s   loc_FFF15E07  ; XREF OUT: 0xFFF15E07:loc_FFF15E07
loc_FFF15E02:
  ; XREF IN: 0xFFF15DFB(Code_Near_Jump)
  FFF15E02  599505            movu.b  5[r9], r5
  FFF15E05  6015              sub     #1, r5
loc_FFF15E07:
  ; XREF IN: 0xFFF15E01(Code_Near_Jump)
  FFF15E07  C79505            mov.b   r5, 5[r9]
  FFF15E0A  6601              mov.l   #0, r1
loc_FFF15E0C:
  ; XREF IN: 0xFFF15DED(Code_Near_Jump)
  FFF15E0C  599506            movu.b  6[r9], r5
  FFF15E0F  6115              cmp     #1, r5
  FFF15E11  2124              bne.b   loc_FFF15E35  ; XREF OUT: 0xFFF15E35:loc_FFF15E35
  FFF15E13  6601              mov.l   #0, r1
  FFF15E15  3972E7            bsr.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF15E18  6601              mov.l   #0, r1
  FFF15E1A  C79106            mov.b   r1, 6[r9]
  FFF15E1D  C79108            mov.b   r1, 8[r9]
  FFF15E20  C79116            mov.b   r1, 16h[r9]
  FFF15E23  C79115            mov.b   r1, 15h[r9]
  FFF15E26  2E0F              bra.b   loc_FFF15E35  ; XREF OUT: 0xFFF15E35:loc_FFF15E35
loc_FFF15E28:
  ; XREF IN: 0xFFF15DF7(Code_Near_Jump)
  FFF15E28  EF16              mov.l   r1, r6
  FFF15E2A  6111              cmp     #1, r1
  FFF15E2C  1D                bne.s   loc_FFF15E31  ; XREF OUT: 0xFFF15E31:loc_FFF15E31
  FFF15E2D  6227              add     #2, r7
  FFF15E2F  2EC0              bra.b   loc_FFF15DEF  ; XREF OUT: 0xFFF15DEF:loc_FFF15DEF
loc_FFF15E31:
  ; XREF IN: 0xFFF15E2C(Code_Near_Jump)
  FFF15E31  6217              add     #1, r7
  FFF15E33  2EBC              bra.b   loc_FFF15DEF  ; XREF OUT: 0xFFF15DEF:loc_FFF15DEF
loc_FFF15E35:
  ; XREF IN: 0xFFF15E11(Code_Near_Jump), 0xFFF15E26(Code_Near_Jump)
  FFF15E35  3F6904            rtsd    #10h, r6-r9
