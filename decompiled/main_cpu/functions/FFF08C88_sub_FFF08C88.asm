; ============================================================================
; Function: sub_FFF08C88
; Address:  0xFFF08C88 - 0xFFF08D70 (size=232 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0999D (sub_FFF09993) [Code_Near_Call]
;   <- 0xFFF0A801 (sub_FFF0A7F9) [Code_Near_Call]
;   <- 0xFFF0B573 (sub_FFF0B55D) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1AAD3 (sub_FFF1AAD3) [Code_Near_Call]
;   -> 0xFFF1A96B (sub_FFF1A96B) [Code_Near_Call]
;   -> 0xFFF29B8A (sub_FFF29B8A) [Code_Near_Call]
;   -> 0xFFF29BAE (sub_FFF29BAE) [Code_Near_Call]
; ============================================================================

sub_FFF08C88:
  ; XREF IN: 0xFFF0999D(Code_Near_Call), 0xFFF0A801(Code_Near_Call), 0xFFF0B573(Code_Near_Call)
  FFF08C88  6E67              pushm   r6-r7
  FFF08C8A  6622              mov.l   #2, r2
  FFF08C8C  EF16              mov.l   r1, r6
  FFF08C8E  05451E01          bsr.a   sub_FFF1AAD3  ; XREF OUT: 0xFFF1AAD3:sub_FFF1AAD3
  FFF08C92  FB7EFFFF00        mov.l   #byte_FFFF, r7  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF08C97  6101              cmp     #0, r1
  FFF08C99  3AD200            beq.w   loc_FFF08D6B  ; XREF OUT: 0xFFF08D6B:loc_FFF08D6B
  FFF08C9C  EF61              mov.l   r6, r1
  FFF08C9E  05CD1C01          bsr.a   sub_FFF1A96B  ; XREF OUT: 0xFFF1A96B:sub_FFF1A96B
  FFF08CA2  6111              cmp     #1, r1
  FFF08CA4  2805              bge.b   loc_FFF08CA9  ; XREF OUT: 0xFFF08CA9:loc_FFF08CA9
  FFF08CA6  38C500            bra.w   loc_FFF08D6B  ; XREF OUT: 0xFFF08D6B:loc_FFF08D6B
loc_FFF08CA9:
  ; XREF IN: 0xFFF08CA4(Code_Near_Jump)
  FFF08CA9  7551DD            cmp     #-23h, r1
  FFF08CAC  2505              bleu.b  loc_FFF08CB1  ; XREF OUT: 0xFFF08CB1:loc_FFF08CB1
  FFF08CAE  38BD00            bra.w   loc_FFF08D6B  ; XREF OUT: 0xFFF08D6B:loc_FFF08D6B
loc_FFF08CB1:
  ; XREF IN: 0xFFF08CAC(Code_Near_Jump)
  FFF08CB1  6011              sub     #1, r1
  FFF08CB3  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF08CB9  5F16              movu.w  r1, r6
  FFF08CBB  F55002            btst    #0, 2[r5].b
  FFF08CBE  211A              bne.b   loc_FFF08CD8  ; XREF OUT: 0xFFF08CD8:loc_FFF08CD8
  FFF08CC0  FB428282F8FF      mov.l   #unk_FFF88282, r4  ; XREF OUT: 0xFFF88282:unk_FFF88282
  FFF08CC6  FDC265            shll    #2, r6, r5
  FFF08CC9  4B54              add     r5, r4
  FFF08CCB  B04D              movu.b  1[r4], r5
  FFF08CCD  6115              cmp     #1, r5
  FFF08CCF  19                bne.s   loc_FFF08CD8  ; XREF OUT: 0xFFF08CD8:loc_FFF08CD8
  FFF08CD0  B84D              movu.w  2[r4], r5
  FFF08CD2  755511            cmp     #11h, r5
  FFF08CD5  3A9600            beq.w   loc_FFF08D6B  ; XREF OUT: 0xFFF08D6B:loc_FFF08D6B
loc_FFF08CD8:
  ; XREF IN: 0xFFF08CBE(Code_Near_Jump), 0xFFF08CCF(Code_Near_Jump)
  FFF08CD8  FB52DFE90000      mov.l   #byte_E9DF, r5  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF08CDE  5851              movu.b  [r5], r1
  FFF08CE0  6101              cmp     #0, r1
  FFF08CE2  2124              bne.b   loc_FFF08D06  ; XREF OUT: 0xFFF08D06:loc_FFF08D06
  FFF08CE4  FB228282F8FF      mov.l   #unk_FFF88282, r2  ; XREF OUT: 0xFFF88282:unk_FFF88282
  FFF08CEA  FDC265            shll    #2, r6, r5
  FFF08CED  4B52              add     r5, r2
  FFF08CEF  B02D              movu.b  1[r2], r5
  FFF08CF1  6105              cmp     #0, r5
  FFF08CF3  2113              bne.b   loc_FFF08D06  ; XREF OUT: 0xFFF08D06:loc_FFF08D06
  FFF08CF5  B82B              movu.w  2[r2], r3
  FFF08CF7  FB428672F8FF      mov.l   #unk_FFF87286, r4  ; XREF OUT: 0xFFF87286:unk_FFF87286
  FFF08CFD  6C53              shll    #5, r3
  FFF08CFF  FEC345            movu.b  [r3, r4], r5
  FFF08D02  6115              cmp     #1, r5
  FFF08D04  2067              beq.b   loc_FFF08D6B  ; XREF OUT: 0xFFF08D6B:loc_FFF08D6B
loc_FFF08D06:
  ; XREF IN: 0xFFF08CE2(Code_Near_Jump), 0xFFF08CF3(Code_Near_Jump)
  FFF08D06  6101              cmp     #0, r1
  FFF08D08  2124              bne.b   loc_FFF08D2C  ; XREF OUT: 0xFFF08D2C:loc_FFF08D2C
  FFF08D0A  FB328282F8FF      mov.l   #unk_FFF88282, r3  ; XREF OUT: 0xFFF88282:unk_FFF88282
  FFF08D10  FDC265            shll    #2, r6, r5
  FFF08D13  4B53              add     r5, r3
  FFF08D15  B03D              movu.b  1[r3], r5
  FFF08D17  6105              cmp     #0, r5
  FFF08D19  2013              beq.b   loc_FFF08D2C  ; XREF OUT: 0xFFF08D2C:loc_FFF08D2C
  FFF08D1B  B83C              movu.w  2[r3], r4
  FFF08D1D  FB52231DF8FF      mov.l   #unk_FFF81D23, r5  ; XREF OUT: 0xFFF81D23:unk_FFF81D23
  FFF08D23  6C54              shll    #5, r4
  FFF08D25  FEC453            movu.b  [r4, r5], r3
  FFF08D28  6113              cmp     #1, r3
  FFF08D2A  2041              beq.b   loc_FFF08D6B  ; XREF OUT: 0xFFF08D6B:loc_FFF08D6B
loc_FFF08D2C:
  ; XREF IN: 0xFFF08D08(Code_Near_Jump), 0xFFF08D19(Code_Near_Jump)
  FFF08D2C  055E0E02          bsr.a   sub_FFF29B8A  ; XREF OUT: 0xFFF29B8A:sub_FFF29B8A
  FFF08D30  6101              cmp     #0, r1
  FFF08D32  211A              bne.b   loc_FFF08D4C  ; XREF OUT: 0xFFF08D4C:loc_FFF08D4C
  FFF08D34  FB428282F8FF      mov.l   #unk_FFF88282, r4  ; XREF OUT: 0xFFF88282:unk_FFF88282
  FFF08D3A  FDC265            shll    #2, r6, r5
  FFF08D3D  4B54              add     r5, r4
  FFF08D3F  B04D              movu.b  1[r4], r5
  FFF08D41  6115              cmp     #1, r5
  FFF08D43  19                bne.s   loc_FFF08D4C  ; XREF OUT: 0xFFF08D4C:loc_FFF08D4C
  FFF08D44  B84D              movu.w  2[r4], r5
  FFF08D46  76050001          cmp     #100h, r5
  FFF08D4A  2021              beq.b   loc_FFF08D6B  ; XREF OUT: 0xFFF08D6B:loc_FFF08D6B
loc_FFF08D4C:
  ; XREF IN: 0xFFF08D32(Code_Near_Jump), 0xFFF08D43(Code_Near_Jump)
  FFF08D4C  05620E02          bsr.a   sub_FFF29BAE  ; XREF OUT: 0xFFF29BAE:sub_FFF29BAE
  FFF08D50  6101              cmp     #0, r1
  FFF08D52  2117              bne.b   loc_FFF08D69  ; XREF OUT: 0xFFF08D69:loc_FFF08D69
  FFF08D54  FB428282F8FF      mov.l   #unk_FFF88282, r4  ; XREF OUT: 0xFFF88282:unk_FFF88282
  FFF08D5A  FDC265            shll    #2, r6, r5
  FFF08D5D  4B54              add     r5, r4
  FFF08D5F  B04D              movu.b  1[r4], r5
  FFF08D61  6115              cmp     #1, r5
  FFF08D63  1E                bne.s   loc_FFF08D69  ; XREF OUT: 0xFFF08D69:loc_FFF08D69
  FFF08D64  B84D              movu.w  2[r4], r5
  FFF08D66  6195              cmp     #9, r5
  FFF08D68  13                beq.s   loc_FFF08D6B  ; XREF OUT: 0xFFF08D6B:loc_FFF08D6B
loc_FFF08D69:
  ; XREF IN: 0xFFF08D52(Code_Near_Jump), 0xFFF08D63(Code_Near_Jump)
  FFF08D69  EF67              mov.l   r6, r7
loc_FFF08D6B:
  ; XREF IN: 0xFFF08C99(Code_Near_Jump), 0xFFF08CA6(Code_Near_Jump), 0xFFF08CAE(Code_Near_Jump), 0xFFF08CD5(Code_Near_Jump), 0xFFF08D04(Code_Near_Jump), 0xFFF08D2A(Code_Near_Jump), 0xFFF08D4A(Code_Near_Jump), 0xFFF08D68(Code_Near_Jump)
  FFF08D6B  5F71              movu.w  r7, r1
  FFF08D6D  3F6702            rtsd    #8, r6-r7
