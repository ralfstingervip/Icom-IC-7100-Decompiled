; ============================================================================
; Function: sub_FFF76815
; Address:  0xFFF76815 - 0xFFF76841 (size=44 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF76A04 (sub_FFF76841) [Code_Near_Call]
;   <- 0xFFF76A14 (sub_FFF76841) [Code_Near_Call]
; ============================================================================

sub_FFF76815:
  ; XREF IN: 0xFFF76A04(Code_Near_Call), 0xFFF76A14(Code_Near_Call)
  FFF76815  B124              movu.b  4[r2], r4
  FFF76817  EF15              mov.l   r1, r5
  FFF76819  4D2405            mul     5[r2], r4
  FFF7681C  FC2745            divu    r4, r5
  FFF7681F  EF3F              mov.l   r3, r15
  FFF76821  EF43              mov.l   r4, r3
  FFF76823  D7F501            mov.w   r5, 2[r15]
  FFF76826  5F55              movu.w  r5, r5
  FFF76828  4F35              mul     r3, r5
  FFF7682A  4351              sub     r5, r1
  FFF7682C  EF15              mov.l   r1, r5
  FFF7682E  FC252505          divu    5[r2], r5
  FFF76832  C3F5              mov.b   r5, [r15]
  FFF76834  5B55              movu.b  r5, r5
  FFF76836  4D2505            mul     5[r2], r5
  FFF76839  4351              sub     r5, r1
  FFF7683B  6211              add     #1, r1
  FFF7683D  C7F101            mov.b   r1, 1[r15]
  FFF76840  02                rts
