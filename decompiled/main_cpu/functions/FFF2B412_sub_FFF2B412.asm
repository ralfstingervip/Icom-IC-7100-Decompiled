; ============================================================================
; Function: sub_FFF2B412
; Address:  0xFFF2B412 - 0xFFF2B438 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C7D1 (sub_FFF1C774) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2B301 (sub_FFF2B301) [Code_Near_Call]
;   -> 0xFFF2D041 (sub_FFF2D041) [Code_Near_Jump]
; ============================================================================

sub_FFF2B412:
  ; XREF IN: 0xFFF1C7D1(Code_Near_Call)
  FFF2B412  6E67              pushm   r6-r7
  FFF2B414  5B17              movu.b  r1, r7
  FFF2B416  6606              mov.l   #0, r6
loc_FFF2B418:
  ; XREF IN: 0xFFF2B425(Code_Near_Jump)
  FFF2B418  EF72              mov.l   r7, r2
  FFF2B41A  EF61              mov.l   r6, r1
  FFF2B41C  6216              add     #1, r6
  FFF2B41E  39E3FE            bsr.w   sub_FFF2B301  ; XREF OUT: 0xFFF2B301:sub_FFF2B301
  FFF2B421  76060401          cmp     #104h, r6
  FFF2B425  29F3              blt.b   loc_FFF2B418  ; XREF OUT: 0xFFF2B418:loc_FFF2B418
  FFF2B427  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2B42D  F9446C00          mov.b   #0, 6Ch[r4]
  FFF2B431  EF71              mov.l   r7, r1
  FFF2B433  6F67              popm    r6-r7
  FFF2B435  380C1C            bra.w   sub_FFF2D041  ; XREF OUT: 0xFFF2D041:sub_FFF2D041
