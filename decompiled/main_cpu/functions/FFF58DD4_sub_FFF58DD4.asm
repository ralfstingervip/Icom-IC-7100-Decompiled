; ============================================================================
; Function: sub_FFF58DD4
; Address:  0xFFF58DD4 - 0xFFF58E07 (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF51B06 (sub_FFF51ABD) [Code_Near_Call]
; ============================================================================

sub_FFF58DD4:
  ; XREF IN: 0xFFF51B06(Code_Near_Call)
  FFF58DD4  6040              sub     #4, sp
  FFF58DD6  5F11              movu.w  r1, r1
  FFF58DD8  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF58DDE  6C11              shll    #1, r1
  FFF58DE0  4B14              add     r1, r4
  FFF58DE2  B84D              movu.w  2[r4], r5
  FFF58DE4  F80600            mov.l   #0, 4+var_4[sp]
  FFF58DE7  76058403          cmp     #384h, r5
  FFF58DEB  2218              bgeu.b  loc_FFF58E03  ; XREF OUT: 0xFFF58E03:loc_FFF58E03
  FFF58DED  EF54              mov.l   r5, r4
  FFF58DEF  FB22764A0000      mov.l   #byte_4A76, r2  ; XREF OUT: 0x00004A76:byte_4A76
  FFF58DF5  6374              mul     #7, r4
  FFF58DF7  4B42              add     r4, r2
  FFF58DF9  5825              movu.b  [r2], r5
  FFF58DFB  75552A            cmp     #2Ah, r5 ; '*'
  FFF58DFE  1D                bne.s   loc_FFF58E03  ; XREF OUT: 0xFFF58E03:loc_FFF58E03
  FFF58DFF  6212              add     #1, r2
  FFF58E01  E020              mov.l   [r2], 4+var_4[sp]
loc_FFF58E03:
  ; XREF IN: 0xFFF58DEB(Code_Near_Jump), 0xFFF58DFE(Code_Near_Jump)
  FFF58E03  EC01              mov.l   4+var_4[sp], r1
  FFF58E05  6701              rtsd    #1
