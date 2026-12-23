; ============================================================================
; Function: sub_803CECC
; Address:  0x0803CECC - 0x0803D0C2 (size=502 bytes, chunks=1)
; Callers (2):
;   <- 0x0803BD92 (sub_803BD58) [Code_Near_Jump]
;   <- 0x0803C846 (sub_803C704) [Code_Near_Jump]
; Callees (11):
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F358 (sub_802F358) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FBA8 (sub_802FBA8) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
; Strings referenced (1):
;   0x0803D0C4: '[  ]'
; ============================================================================

sub_803CECC:
  ; XREF IN: 0x0803BD92(Code_Near_Jump)
  0803CECC  2DE9F247          PUSH.W  {R1,R4-R10,LR}
  0803CED0  87B0              SUB     SP, SP, #0x1C
  0803CED2  0446              MOV     R4, R0
  0803CED4  9246              MOV     R10, R2
  0803CED6  002C              CMP     R4, #0
  0803CED8  18BF              IT NE
  0803CEDA  BAF1000F          CMPNE.W R10, #0
  0803CEDE  00F0ED80          BEQ.W   loc_803D0BC  ; XREF OUT: 0x0803D0BC:loc_803D0BC
  0803CEE2  2621              MOVS    R1, #0x26 ; '&'
  0803CEE4  FDF7D2FA          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803CEE8  A078              LDRB    R0, [R4,#2]
  0803CEEA  821F              SUBS    R2, R0, #6
  0803CEEC  D2B2              UXTB    R2, R2
  0803CEEE  2B21              MOVS    R1, #0x2B ; '+'
  0803CEF0  2078              LDRB    R0, [R4]
  0803CEF2  801D              ADDS    R0, R0, #6
  0803CEF4  C0B2              UXTB    R0, R0
  0803CEF6  F1F7D9FF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803CEFA  A078              LDRB    R0, [R4,#2]
  0803CEFC  821F              SUBS    R2, R0, #6
  0803CEFE  D2B2              UXTB    R2, R2
  0803CF00  4721              MOVS    R1, #0x47 ; 'G'
  0803CF02  2078              LDRB    R0, [R4]
  0803CF04  801D              ADDS    R0, R0, #6
  0803CF06  C0B2              UXTB    R0, R0
  0803CF08  F1F7D0FF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803CF0C  A078              LDRB    R0, [R4,#2]
  0803CF0E  821F              SUBS    R2, R0, #6
  0803CF10  D2B2              UXTB    R2, R2
  0803CF12  6321              MOVS    R1, #0x63 ; 'c'
  0803CF14  2078              LDRB    R0, [R4]
  0803CF16  801D              ADDS    R0, R0, #6
  0803CF18  C0B2              UXTB    R0, R0
  0803CF1A  F1F7C7FF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803CF1E  0026              MOVS    R6, #0
  0803CF20  5746              MOV     R7, R10
  0803CF22  4FF00F08          MOV.W   R8, #0xF
  0803CF26  0FF29C19          ADR.W   R9, asc_803D0C4; "[  ]"  ; XREF OUT: 0x0803D0C4:asc_803D0C4
loc_803CF2A:
  ; XREF IN: 0x0803D0B8(Code_Near_Jump)
  0803CF2A  B879              LDRB    R0, [R7,#6]
  0803CF2C  FF28              CMP     R0, #0xFF
  0803CF2E  04BF              ITT EQ
  0803CF30  F879              LDRBEQ  R0, [R7,#7]
  0803CF32  FF28              CMPEQ   R0, #0xFF
  0803CF34  00F0BB80          BEQ.W   loc_803D0AE  ; XREF OUT: 0x0803D0AE:loc_803D0AE
  0803CF38  84F80180          STRB.W  R8, [R4,#1]
  0803CF3C  2078              LDRB    R0, [R4]
  0803CF3E  0930              ADDS    R0, #9
  0803CF40  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0803CF44  6078              LDRB    R0, [R4,#1]
  0803CF46  411D              ADDS    R1, R0, #5
  0803CF48  8DF80910          STRB.W  R1, [SP,#0x40+var_37]
  0803CF4C  1520              MOVS    R0, #0x15
  0803CF4E  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0803CF52  1320              MOVS    R0, #0x13
  0803CF54  8DF80B00          STRB.W  R0, [SP,#0x40+var_35]
  0803CF58  701C              ADDS    R0, R6, #1
  0803CF5A  9AF80F20          LDRB.W  R2, [R10,#0xF]
  0803CF5E  8242              CMP     R2, R0
  0803CF60  1CBF              ITT NE
  0803CF62  9AF80E20          LDRBNE.W R2, [R10,#0xE]
  0803CF66  8242              CMPNE   R2, R0
  0803CF68  0CD1              BNE     loc_803CF84  ; XREF OUT: 0x0803CF84:loc_803CF84
  0803CF6A  0120              MOVS    R0, #1
  0803CF6C  0090              STR     R0, [SP,#0x40+var_40]
  0803CF6E  1323              MOVS    R3, #0x13
  0803CF70  1522              MOVS    R2, #0x15
  0803CF72  C9B2              UXTB    R1, R1
  0803CF74  9DF80800          LDRB.W  R0, [SP,#0x40+var_38]
  0803CF78  F2F736FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803CF7C  0120              MOVS    R0, #1
  0803CF7E  0090              STR     R0, [SP,#0x40+var_40]
  0803CF80  0023              MOVS    R3, #0
  0803CF82  02E0              B       loc_803CF8A  ; XREF OUT: 0x0803CF8A:loc_803CF8A
loc_803CF84:
  ; XREF IN: 0x0803CF68(Code_Near_Jump)
  0803CF84  0020              MOVS    R0, #0
  0803CF86  0090              STR     R0, [SP,#0x40+var_40]
  0803CF88  0023              MOVS    R3, #0
loc_803CF8A:
  ; XREF IN: 0x0803CF82(Code_Near_Jump)
  0803CF8A  BA1D              ADDS    R2, R7, #6
  0803CF8C  6078              LDRB    R0, [R4,#1]
  0803CF8E  C11D              ADDS    R1, R0, #7
  0803CF90  C9B2              UXTB    R1, R1
  0803CF92  2078              LDRB    R0, [R4]
  0803CF94  0B30              ADDS    R0, #0xB
  0803CF96  C0B2              UXTB    R0, R0
  0803CF98  F2F7DEF9          BL      sub_802F358  ; XREF OUT: 0x0802F358:sub_802F358
  0803CF9C  2078              LDRB    R0, [R4]
  0803CF9E  1F30              ADDS    R0, #0x1F
  0803CFA0  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0803CFA4  6078              LDRB    R0, [R4,#1]
  0803CFA6  0930              ADDS    R0, #9
  0803CFA8  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0803CFAC  1820              MOVS    R0, #0x18
  0803CFAE  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0803CFB2  0C20              MOVS    R0, #0xC
  0803CFB4  8DF80B00          STRB.W  R0, [SP,#0x40+var_35]
  0803CFB8  0720              MOVS    R0, #7
  0803CFBA  8DF81000          STRB.W  R0, [SP,#0x40+var_30]
  0803CFBE  0020              MOVS    R0, #0
  0803CFC0  8DF81900          STRB.W  R0, [SP,#0x40+var_27]
  0803CFC4  0521              MOVS    R1, #5
  0803CFC6  4846              MOV     R0, R9
  0803CFC8  F2F7AEFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803CFCC  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  0803CFD0  CDF81490          STR.W   R9, [SP,#0x40+var_2C]
  0803CFD4  0022              MOVS    R2, #0
  0803CFD6  04A9              ADD     R1, SP, #0x40+var_30
  0803CFD8  02A8              ADD     R0, SP, #0x40+var_38
  0803CFDA  FDF7FBFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803CFDE  2078              LDRB    R0, [R4]
  0803CFE0  2530              ADDS    R0, #0x25 ; '%'
  0803CFE2  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0803CFE6  6078              LDRB    R0, [R4,#1]
  0803CFE8  0B30              ADDS    R0, #0xB
  0803CFEA  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0803CFEE  0C20              MOVS    R0, #0xC
  0803CFF0  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0803CFF4  0720              MOVS    R0, #7
  0803CFF6  8DF80B00          STRB.W  R0, [SP,#0x40+var_35]
  0803CFFA  0120              MOVS    R0, #1
  0803CFFC  8DF81000          STRB.W  R0, [SP,#0x40+var_30]
  0803D000  8DF81900          STRB.W  R0, [SP,#0x40+var_27]
  0803D004  0221              MOVS    R1, #2
  0803D006  B81D              ADDS    R0, R7, #6
  0803D008  F2F78EFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D00C  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  0803D010  07F20600          ADDW    R0, R7, #6
  0803D014  0590              STR     R0, [SP,#0x40+var_2C]
  0803D016  0022              MOVS    R2, #0
  0803D018  04A9              ADD     R1, SP, #0x40+var_30
  0803D01A  02A8              ADD     R0, SP, #0x40+var_38
  0803D01C  FDF7DAFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803D020  2078              LDRB    R0, [R4]
  0803D022  3B30              ADDS    R0, #0x3B ; ';'
  0803D024  8DF80800          STRB.W  R0, [SP,#0x40+var_38]
  0803D028  6078              LDRB    R0, [R4,#1]
  0803D02A  0930              ADDS    R0, #9
  0803D02C  8DF80900          STRB.W  R0, [SP,#0x40+var_37]
  0803D030  6620              MOVS    R0, #0x66 ; 'f'
  0803D032  8DF80A00          STRB.W  R0, [SP,#0x40+var_36]
  0803D036  0C20              MOVS    R0, #0xC
  0803D038  8DF80B00          STRB.W  R0, [SP,#0x40+var_35]
  0803D03C  0020              MOVS    R0, #0
  0803D03E  8DF81900          STRB.W  R0, [SP,#0x40+var_27]
  0803D042  B81D              ADDS    R0, R7, #6
  0803D044  F2F7B0FD          BL      sub_802FBA8  ; XREF OUT: 0x0802FBA8:sub_802FBA8
  0803D048  0546              MOV     R5, R0
  0803D04A  07AA              ADD     R2, SP, #0x40+var_24
  0803D04C  0021              MOVS    R1, #0
  0803D04E  04A8              ADD     R0, SP, #0x40+var_30
  0803D050  03F029FA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803D054  9DF81000          LDRB.W  R0, [SP,#0x40+var_30]
  0803D058  0328              CMP     R0, #3
  0803D05A  06D1              BNE     loc_803D06A  ; XREF OUT: 0x0803D06A:loc_803D06A
  0803D05C  6868              LDR     R0, [R5,#4]
  0803D05E  F3F75DFB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0803D062  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  0803D066  6868              LDR     R0, [R5,#4]
  0803D068  0AE0              B       loc_803D080  ; XREF OUT: 0x0803D080:loc_803D080
loc_803D06A:
  ; XREF IN: 0x0803D05A(Code_Near_Jump)
  0803D06A  2878              LDRB    R0, [R5]
  0803D06C  10B1              CBZ     R0, loc_803D074  ; XREF OUT: 0x0803D074:loc_803D074
  0803D06E  0620              MOVS    R0, #6
  0803D070  8DF81000          STRB.W  R0, [SP,#0x40+var_30]
loc_803D074:
  ; XREF IN: 0x0803D06C(Code_Near_Jump)
  0803D074  A868              LDR     R0, [R5,#8]
  0803D076  F3F751FB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0803D07A  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  0803D07E  A868              LDR     R0, [R5,#8]
loc_803D080:
  ; XREF IN: 0x0803D068(Code_Near_Jump)
  0803D080  0590              STR     R0, [SP,#0x40+var_2C]
  0803D082  03A8              ADD     R0, SP, #0x40+var_34
  0803D084  0190              STR     R0, [SP,#0x40+var_3C]
  0803D086  0DF10D00          ADD.W   R0, SP, #0x40+var_33
  0803D08A  0090              STR     R0, [SP,#0x40+var_40]
  0803D08C  9DF80A30          LDRB.W  R3, [SP,#0x40+var_36]
  0803D090  04AA              ADD     R2, SP, #0x40+var_30
  0803D092  F1B2              UXTB    R1, R6
  0803D094  0020              MOVS    R0, #0
  0803D096  01F02DFA          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803D09A  9DF80C00          LDRB.W  R0, [SP,#0x40+var_34]
  0803D09E  0090              STR     R0, [SP,#0x40+var_40]
  0803D0A0  9DF80D30          LDRB.W  R3, [SP,#0x40+var_33]
  0803D0A4  0022              MOVS    R2, #0
  0803D0A6  04A9              ADD     R1, SP, #0x40+var_30
  0803D0A8  02A8              ADD     R0, SP, #0x40+var_38
  0803D0AA  FDF7D8FA          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_803D0AE:
  ; XREF IN: 0x0803CF34(Code_Near_Jump)
  0803D0AE  761C              ADDS    R6, R6, #1
  0803D0B0  08F11C08          ADD.W   R8, R8, #0x1C
  0803D0B4  BF1C              ADDS    R7, R7, #2
  0803D0B6  042E              CMP     R6, #4
  0803D0B8  FFF637AF          BLT.W   loc_803CF2A  ; XREF OUT: 0x0803CF2A:loc_803CF2A
loc_803D0BC:
  ; XREF IN: 0x0803C846(Code_Near_Jump), 0x0803CEDE(Code_Near_Jump)
  0803D0BC  08B0              ADD     SP, SP, #0x20 ; ' '
  0803D0BE  BDE8F087          POP.W   {R4-R10,PC}
