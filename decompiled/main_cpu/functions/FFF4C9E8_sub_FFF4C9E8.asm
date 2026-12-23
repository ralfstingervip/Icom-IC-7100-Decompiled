; ============================================================================
; Function: sub_FFF4C9E8
; Address:  0xFFF4C9E8 - 0xFFF4CA6D (size=133 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3EFC4 (sub_FFF3EFC1) [Code_Near_Call]
; ============================================================================

sub_FFF4C9E8:
  ; XREF IN: 0xFFF3EFC4(Code_Near_Call)
  FFF4C9E8  FB125CD00000      mov.l   #byte_D05C, r1  ; XREF OUT: 0x0000D05C:byte_D05C
  FFF4C9EE  711407            add     #7, r1, r4
  FFF4C9F1  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF4C9F7  5812              movu.b  [r1], r2
  FFF4C9F9  E04F              mov.l   [r4], [r15]
  FFF4C9FB  59F404            movu.b  4[r15], r4
  FFF4C9FE  64F2              and     #0Fh, r2
  FFF4CA00  64F4              and     #0Fh, r4
  FFF4CA02  6C42              shll    #4, r2
  FFF4CA04  5724              or      r2, r4
  FFF4CA06  B01A              movu.b  1[r1], r2
  FFF4CA08  C7F404            mov.b   r4, 4[r15]
  FFF4CA0B  59F405            movu.b  5[r15], r4
  FFF4CA0E  6432              and     #3, r2
  FFF4CA10  7624E700          and     #0E7h, r4
  FFF4CA14  6C32              shll    #3, r2
  FFF4CA16  5724              or      r2, r4
  FFF4CA18  C7F405            mov.b   r4, 5[r15]
  FFF4CA1B  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF4CA21  5A45D408          movu.b  8D4h[r4], r5
  FFF4CA25  59F405            movu.b  5[r15], r4
  FFF4CA28  6865              shlr    #6, r5
  FFF4CA2A  6435              and     #3, r5
  FFF4CA2C  7624F900          and     #0F9h, r4
  FFF4CA30  6C15              shll    #1, r5
  FFF4CA32  5754              or      r5, r4
  FFF4CA34  C7F405            mov.b   r4, 5[r15]
  FFF4CA37  71140B            add     #0Bh, r1, r4
  FFF4CA3A  EC45              mov.l   [r4], r5
  FFF4CA3C  71F40A            add     #0Ah, r15, r4
  FFF4CA3F  E345              mov.l   r5, [r4]
  FFF4CA41  59F504            movu.b  4[r15], r5
  FFF4CA44  F1FF05            bclr    #7, 5[r15].b
  FFF4CA47  7625F000          and     #0F0h, r5
  FFF4CA4B  7835              bset    #3, r5
  FFF4CA4D  C7F504            mov.b   r5, 4[r15]
  FFF4CA50  59F505            movu.b  5[r15], r5
  FFF4CA53  F9F40708          mov.b   #8, 7[r15]
  FFF4CA57  76259F00          and     #9Fh, r5
  FFF4CA5B  C7F505            mov.b   r5, 5[r15]
  FFF4CA5E  C51F020E          mov.b   2[r1], 0Eh[r15]
  FFF4CA62  F1F805            bclr    #0, 5[r15].b
  FFF4CA65  F1FF06            bclr    #7, 6[r15].b
  FFF4CA68  F9F9040008        mov.w   #800h, 8[r15]
