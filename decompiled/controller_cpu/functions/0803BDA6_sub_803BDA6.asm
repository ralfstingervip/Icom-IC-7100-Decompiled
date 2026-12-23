; ============================================================================
; Function: sub_803BDA6
; Address:  0x0803BDA6 - 0x0803C038 (size=658 bytes, chunks=1)
; Callers (1):
;   <- 0x080342C4 (sub_8034050) [Code_Near_Call]
; Callees (8):
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0803D6B8 (sub_803D6B8) [Code_Near_Call]
;   -> 0x0803ABC8 (sub_803ABC8) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803D34C (sub_803D34C) [Code_Near_Call]
; ============================================================================

sub_803BDA6:
  ; XREF IN: 0x080342C4(Code_Near_Call)
  0803BDA6  10B5              PUSH    {R4,LR}
  0803BDA8  84B0              SUB     SP, SP, #0x10
  0803BDAA  0020              MOVS    R0, #0
  0803BDAC  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803BDB0  1420              MOVS    R0, #0x14
  0803BDB2  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  0803BDB6  C820              MOVS    R0, #0xC8
  0803BDB8  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  0803BDBC  2F20              MOVS    R0, #0x2F ; '/'
  0803BDBE  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  0803BDC2  2621              MOVS    R1, #0x26 ; '&'
  0803BDC4  00A8              ADD     R0, SP, #0x18+var_18
  0803BDC6  FEF761FB          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803BDCA  2D22              MOVS    R2, #0x2D ; '-'
  0803BDCC  1521              MOVS    R1, #0x15
  0803BDCE  1D20              MOVS    R0, #0x1D
  0803BDD0  F3F793F9          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803BDD4  DFF8744A          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0803C84C:off_803C84C, 0x20001044:unk_20001044
  0803BDD8  94F83600          LDRB.W  R0, [R4,#(byte_2000107A - 0x20001044)]  ; XREF OUT: 0x2000107A:byte_2000107A
  0803BDDC  0006              LSLS    R0, R0, #0x18
  0803BDDE  40F18980          BPL.W   loc_803BEF4  ; XREF OUT: 0x0803BEF4:loc_803BEF4
  0803BDE2  C622              MOVS    R2, #0xC6
  0803BDE4  2821              MOVS    R1, #0x28 ; '('
  0803BDE6  0120              MOVS    R0, #1
  0803BDE8  F3F760F8          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803BDEC  01F064FC          BL      sub_803D6B8  ; XREF OUT: 0x0803D6B8:sub_803D6B8
  0803BDF0  0220              MOVS    R0, #2
  0803BDF2  8DF80400          STRB.W  R0, [SP,#0x18+var_14]
  0803BDF6  0020              MOVS    R0, #0
  0803BDF8  8DF80E00          STRB.W  R0, [SP,#0x18+var_A]
  0803BDFC  94F83600          LDRB.W  R0, [R4,#(byte_2000107A - 0x20001044)]  ; XREF OUT: 0x2000107A:byte_2000107A
  0803BE00  C0F3C100          UBFX.W  R0, R0, #3, #2
  0803BE04  0128              CMP     R0, #1
  0803BE06  5DD1              BNE     loc_803BEC4  ; XREF OUT: 0x0803BEC4:loc_803BEC4
  0803BE08  5A20              MOVS    R0, #0x5A ; 'Z'
  0803BE0A  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803BE0E  1620              MOVS    R0, #0x16
  0803BE10  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  0803BE14  3320              MOVS    R0, #0x33 ; '3'
  0803BE16  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  0803BE1A  1220              MOVS    R0, #0x12
  0803BE1C  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  0803BE20  0021              MOVS    R1, #0
  0803BE22  00A8              ADD     R0, SP, #0x18+var_18
  0803BE24  FEF7D0FE          BL      sub_803ABC8  ; XREF OUT: 0x0803ABC8:sub_803ABC8
  0803BE28  5E20              MOVS    R0, #0x5E ; '^'
  0803BE2A  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803BE2E  1A20              MOVS    R0, #0x1A
  0803BE30  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  0803BE34  1220              MOVS    R0, #0x12
  0803BE36  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  0803BE3A  0020              MOVS    R0, #0
  0803BE3C  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  0803BE40  0220              MOVS    R0, #2
  0803BE42  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  0803BE46  0321              MOVS    R1, #3
  0803BE48  04F17600          ADD.W   R0, R4, #0x76 ; 'v'
  0803BE4C  F3F76CFF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803BE50  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  0803BE54  04F27600          ADDW    R0, R4, #0x76 ; 'v'
  0803BE58  0290              STR     R0, [SP,#0x18+var_10]
  0803BE5A  0022              MOVS    R2, #0
  0803BE5C  01A9              ADD     R1, SP, #0x18+var_14
  0803BE5E  00A8              ADD     R0, SP, #0x18+var_18
  0803BE60  FEF7B8FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803BE64  7020              MOVS    R0, #0x70 ; 'p'
  0803BE66  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803BE6A  1A20              MOVS    R0, #0x1A
  0803BE6C  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  0803BE70  0520              MOVS    R0, #5
  0803BE72  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  0803BE76  0020              MOVS    R0, #0
  0803BE78  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  0803BE7C  0120              MOVS    R0, #1
  0803BE7E  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  0803BE82  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  0803BE86  CEA0              ADR     R0, unk_803C1C0  ; XREF OUT: 0x0803C1C0:unk_803C1C0
  0803BE88  0290              STR     R0, [SP,#0x18+var_10]
  0803BE8A  0022              MOVS    R2, #0
  0803BE8C  01A9              ADD     R1, SP, #0x18+var_14
  0803BE8E  00A8              ADD     R0, SP, #0x18+var_18
  0803BE90  FEF7A0FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803BE94  7520              MOVS    R0, #0x75 ; 'u'
  0803BE96  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803BE9A  1A20              MOVS    R0, #0x1A
  0803BE9C  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  0803BEA0  1220              MOVS    R0, #0x12
  0803BEA2  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  0803BEA6  0020              MOVS    R0, #0
  0803BEA8  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  0803BEAC  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  0803BEB0  0321              MOVS    R1, #3
  0803BEB2  04F17900          ADD.W   R0, R4, #0x79 ; 'y'
  0803BEB6  F3F737FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803BEBA  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  0803BEBE  04F27900          ADDW    R0, R4, #0x79 ; 'y'
  0803BEC2  B1E0              B       loc_803C028  ; XREF OUT: 0x0803C028:loc_803C028
loc_803BEC4:
  ; XREF IN: 0x0803BE06(Code_Near_Jump)
  0803BEC4  0228              CMP     R0, #2
  0803BEC6  40F0B580          BNE.W   loc_803C034  ; XREF OUT: 0x0803C034:loc_803C034
  0803BECA  5820              MOVS    R0, #0x58 ; 'X'
  0803BECC  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803BED0  1620              MOVS    R0, #0x16
  0803BED2  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  0803BED6  3720              MOVS    R0, #0x37 ; '7'
  0803BED8  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  0803BEDC  1220              MOVS    R0, #0x12
  0803BEDE  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  0803BEE2  0021              MOVS    R1, #0
  0803BEE4  00A8              ADD     R0, SP, #0x18+var_18
  0803BEE6  FEF76FFE          BL      sub_803ABC8  ; XREF OUT: 0x0803ABC8:sub_803ABC8
  0803BEEA  5C20              MOVS    R0, #0x5C ; '\'
  0803BEEC  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803BEF0  1A20              MOVS    R0, #0x1A
  0803BEF2  86E0              B       loc_803C002  ; XREF OUT: 0x0803C002:loc_803C002
loc_803BEF4:
  ; XREF IN: 0x0803BDDE(Code_Near_Jump)
  0803BEF4  C622              MOVS    R2, #0xC6
  0803BEF6  2E21              MOVS    R1, #0x2E ; '.'
  0803BEF8  0120              MOVS    R0, #1
  0803BEFA  F2F7D7FF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803BEFE  01F025FA          BL      sub_803D34C  ; XREF OUT: 0x0803D34C:sub_803D34C
  0803BF02  0220              MOVS    R0, #2
  0803BF04  8DF80400          STRB.W  R0, [SP,#0x18+var_14]
  0803BF08  0020              MOVS    R0, #0
  0803BF0A  8DF80E00          STRB.W  R0, [SP,#0x18+var_A]
  0803BF0E  94F83600          LDRB.W  R0, [R4,#(byte_2000107A - 0x20001044)]  ; XREF OUT: 0x2000107A:byte_2000107A
  0803BF12  C0F3C100          UBFX.W  R0, R0, #3, #2
  0803BF16  0128              CMP     R0, #1
  0803BF18  5DD1              BNE     loc_803BFD6  ; XREF OUT: 0x0803BFD6:loc_803BFD6
  0803BF1A  5A20              MOVS    R0, #0x5A ; 'Z'
  0803BF1C  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803BF20  3020              MOVS    R0, #0x30 ; '0'
  0803BF22  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  0803BF26  3320              MOVS    R0, #0x33 ; '3'
  0803BF28  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  0803BF2C  1220              MOVS    R0, #0x12
  0803BF2E  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  0803BF32  0021              MOVS    R1, #0
  0803BF34  00A8              ADD     R0, SP, #0x18+var_18
  0803BF36  FEF747FE          BL      sub_803ABC8  ; XREF OUT: 0x0803ABC8:sub_803ABC8
  0803BF3A  5E20              MOVS    R0, #0x5E ; '^'
  0803BF3C  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803BF40  3420              MOVS    R0, #0x34 ; '4'
  0803BF42  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  0803BF46  1220              MOVS    R0, #0x12
  0803BF48  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  0803BF4C  0020              MOVS    R0, #0
  0803BF4E  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  0803BF52  0220              MOVS    R0, #2
  0803BF54  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  0803BF58  0321              MOVS    R1, #3
  0803BF5A  04F17600          ADD.W   R0, R4, #0x76 ; 'v'
  0803BF5E  F3F7E3FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803BF62  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  0803BF66  04F27600          ADDW    R0, R4, #0x76 ; 'v'
  0803BF6A  0290              STR     R0, [SP,#0x18+var_10]
  0803BF6C  0022              MOVS    R2, #0
  0803BF6E  01A9              ADD     R1, SP, #0x18+var_14
  0803BF70  00A8              ADD     R0, SP, #0x18+var_18
  0803BF72  FEF72FFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803BF76  7020              MOVS    R0, #0x70 ; 'p'
  0803BF78  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803BF7C  3420              MOVS    R0, #0x34 ; '4'
  0803BF7E  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  0803BF82  0520              MOVS    R0, #5
  0803BF84  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  0803BF88  0020              MOVS    R0, #0
  0803BF8A  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  0803BF8E  0120              MOVS    R0, #1
  0803BF90  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  0803BF94  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  0803BF98  89A0              ADR     R0, unk_803C1C0  ; XREF OUT: 0x0803C1C0:unk_803C1C0
  0803BF9A  0290              STR     R0, [SP,#0x18+var_10]
  0803BF9C  0022              MOVS    R2, #0
  0803BF9E  01A9              ADD     R1, SP, #0x18+var_14
  0803BFA0  00A8              ADD     R0, SP, #0x18+var_18
  0803BFA2  FEF717FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803BFA6  7520              MOVS    R0, #0x75 ; 'u'
  0803BFA8  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803BFAC  3420              MOVS    R0, #0x34 ; '4'
  0803BFAE  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  0803BFB2  1220              MOVS    R0, #0x12
  0803BFB4  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  0803BFB8  0020              MOVS    R0, #0
  0803BFBA  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  0803BFBE  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  0803BFC2  0321              MOVS    R1, #3
  0803BFC4  04F17900          ADD.W   R0, R4, #0x79 ; 'y'
  0803BFC8  F3F7AEFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803BFCC  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  0803BFD0  04F27900          ADDW    R0, R4, #0x79 ; 'y'
  0803BFD4  28E0              B       loc_803C028  ; XREF OUT: 0x0803C028:loc_803C028
loc_803BFD6:
  ; XREF IN: 0x0803BF18(Code_Near_Jump)
  0803BFD6  0228              CMP     R0, #2
  0803BFD8  2CD1              BNE     loc_803C034  ; XREF OUT: 0x0803C034:loc_803C034
  0803BFDA  5820              MOVS    R0, #0x58 ; 'X'
  0803BFDC  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803BFE0  3020              MOVS    R0, #0x30 ; '0'
  0803BFE2  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  0803BFE6  3720              MOVS    R0, #0x37 ; '7'
  0803BFE8  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  0803BFEC  1220              MOVS    R0, #0x12
  0803BFEE  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  0803BFF2  0021              MOVS    R1, #0
  0803BFF4  00A8              ADD     R0, SP, #0x18+var_18
  0803BFF6  FEF7E7FD          BL      sub_803ABC8  ; XREF OUT: 0x0803ABC8:sub_803ABC8
  0803BFFA  5C20              MOVS    R0, #0x5C ; '\'
  0803BFFC  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803C000  3420              MOVS    R0, #0x34 ; '4'
loc_803C002:
  ; XREF IN: 0x0803BEF2(Code_Near_Jump)
  0803C002  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  0803C006  2D20              MOVS    R0, #0x2D ; '-'
  0803C008  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  0803C00C  0020              MOVS    R0, #0
  0803C00E  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  0803C012  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  0803C016  0821              MOVS    R1, #8
  0803C018  04F17600          ADD.W   R0, R4, #0x76 ; 'v'
  0803C01C  F3F784FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803C020  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  0803C024  04F27600          ADDW    R0, R4, #0x76 ; 'v'
loc_803C028:
  ; XREF IN: 0x0803BEC2(Code_Near_Jump), 0x0803BFD4(Code_Near_Jump)
  0803C028  0290              STR     R0, [SP,#0x18+var_10]
  0803C02A  0022              MOVS    R2, #0
  0803C02C  01A9              ADD     R1, SP, #0x18+var_14
  0803C02E  00A8              ADD     R0, SP, #0x18+var_18
  0803C030  FEF7D0FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803C034:
  ; XREF IN: 0x0803BEC6(Code_Near_Jump), 0x0803BFD8(Code_Near_Jump)
  0803C034  04B0              ADD     SP, SP, #0x10
  0803C036  10BD              POP     {R4,PC}
