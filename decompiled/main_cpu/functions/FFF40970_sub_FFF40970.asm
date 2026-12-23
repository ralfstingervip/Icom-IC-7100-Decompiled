; ============================================================================
; Function: sub_FFF40970
; Address:  0xFFF40970 - 0xFFF409C6 (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40751 (sub_FFF4072C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF13F05 (sub_FFF13F05) [Code_Near_Call]
;   -> 0xFFF407F8 (sub_FFF407F8) [Code_Near_Call]
; ============================================================================

sub_FFF40970:
  ; XREF IN: 0xFFF40751(Code_Near_Call)
  FFF40970  CF35              mov.b   r3, r5
  FFF40972  60C3              sub     #0Ch, r3
  FFF40974  61C5              cmp     #0Ch, r5
  FFF40976  2804              bge.b   loc_FFF4097A  ; XREF OUT: 0xFFF4097A:loc_FFF4097A
  FFF40978  6603              mov.l   #0, r3
loc_FFF4097A:
  ; XREF IN: 0xFFF40976(Code_Near_Jump)
  FFF4097A  FBF2340A0000      mov.l   #byte_A34, r15  ; XREF OUT: 0x00000A34:byte_A34
  FFF40980  C7F3BF            mov.b   r3, 0BFh[r15]
  FFF40983  C7F455            mov.b   r4, 55h[r15]
  FFF40986  D7F160            mov.w   r1, 0C0h[r15]
  FFF40989  C7F2BE            mov.b   r2, 0BEh[r15]
  FFF4098C  5F11              movu.w  r1, r1
  FFF4098E  057735FD          bsr.a   sub_FFF13F05  ; XREF OUT: 0xFFF13F05:sub_FFF13F05
  FFF40992  FBF2340A0000      mov.l   #byte_A34, r15  ; XREF OUT: 0x00000A34:byte_A34
  FFF40998  72F38A00          add     #8Ah, r15, r3
  FFF4099C  754217            mov.l   #17h, r2
loc_FFF4099F:
  ; XREF IN: 0xFFF409B3(Code_Near_Jump)
  FFF4099F  EF15              mov.l   r1, r5
  FFF409A1  FD8114            shlr    #1, r1, r4
  FFF409A4  6411              and     #1, r1
  FFF409A6  7625FF0F          and     #0FFFh, r5
  FFF409AA  6D61              shll    #16h, r1
  FFF409AC  FD2135            mov.w   r5, [r3+]
  FFF409AF  4B41              add     r4, r1
  FFF409B1  6012              sub     #1, r2
  FFF409B3  21EC              bne.b   loc_FFF4099F  ; XREF OUT: 0xFFF4099F:loc_FFF4099F
  FFF409B5  F9F45302          mov.b   #2, 53h[r15]
  FFF409B9  F9F92766AA        mov.w   #-559Ah, 4Eh[r15]
  FFF409BE  393AFE            bsr.w   sub_FFF407F8  ; XREF OUT: 0xFFF407F8:sub_FFF407F8
  FFF409C1  FB1A0054          mov.l   #5400h, r1
  FFF409C5  02                rts
