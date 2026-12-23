; ============================================================================
; Function: sub_803ADA8
; Address:  0x0803ADA8 - 0x0803AF92 (size=490 bytes, chunks=1)
; Callers (2):
;   <- 0x080589B0 (sub_80587A8) [Code_Near_Call]
;   <- 0x08065D94 (sub_8065B5C) [Code_Near_Call]
; Callees (6):
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x08004596 (sub_8004596) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0803005E (sub_803005E) [Code_Near_Call]
;   -> 0x08004596 (sub_8004596) [Code_Near_Jump]
; ============================================================================

sub_803ADA8:
  ; XREF IN: 0x080589B0(Code_Near_Call), 0x08065D94(Code_Near_Call)
  0803ADA8  2DE9F843          PUSH.W  {R3-R9,LR}
  0803ADAC  0446              MOV     R4, R0
  0803ADAE  0D46              MOV     R5, R1
  0803ADB0  002C              CMP     R4, #0
  0803ADB2  00F0EC80          BEQ.W   locret_803AF8E  ; XREF OUT: 0x0803AF8E:locret_803AF8E
  0803ADB6  6A78              LDRB    R2, [R5,#1]
  0803ADB8  6178              LDRB    R1, [R4,#1]
  0803ADBA  2078              LDRB    R0, [R4]
  0803ADBC  A0EB5200          SUB.W   R0, R0, R2,LSR#1
  0803ADC0  C0B2              UXTB    R0, R0
  0803ADC2  F4F773F8          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803ADC6  A878              LDRB    R0, [R5,#2]
  0803ADC8  4608              LSRS    R6, R0, #1
  0803ADCA  2878              LDRB    R0, [R5]
  0803ADCC  4106              LSLS    R1, R0, #0x19
  0803ADCE  52D5              BPL     loc_803AE76  ; XREF OUT: 0x0803AE76:loc_803AE76
  0803ADD0  6178              LDRB    R1, [R4,#1]
  0803ADD2  A1F11007          SUB.W   R7, R1, #0x10
  0803ADD6  2178              LDRB    R1, [R4]
  0803ADD8  95F90420          LDRSB.W R2, [R5,#4]
  0803ADDC  5118              ADDS    R1, R2, R1
  0803ADDE  891B              SUBS    R1, R1, R6
  0803ADE0  CEB2              UXTB    R6, R1
  0803ADE2  8006              LSLS    R0, R0, #0x1A
  0803ADE4  47BF              ITTEE MI
  0803ADE6  0620              MOVMI   R0, #6
  0803ADE8  4FF00A0C          MOVMI.W R12, #0xA
  0803ADEC  0820              MOVPL   R0, #8
  0803ADEE  4FF0040C          MOVPL.W R12, #4
  0803ADF2  DFF8C48B          LDR.W   R8, =unk_804BF34  ; XREF OUT: 0x0803B9B8:off_803B9B8, 0x0804BF34:unk_804BF34
  0803ADF6  0123              MOVS    R3, #1
  0803ADF8  FAB2              UXTB    R2, R7
  0803ADFA  301A              SUBS    R0, R6, R0
  0803ADFC  411C              ADDS    R1, R0, #1
  0803ADFE  C9B2              UXTB    R1, R1
  0803AE00  08EBCC00          ADD.W   R0, R8, R12,LSL#3
  0803AE04  C9F7C7FB          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803AE08  A878              LDRB    R0, [R5,#2]
  0803AE0A  811E              SUBS    R1, R0, #2
  0803AE0C  0129              CMP     R1, #1
  0803AE0E  0CDB              BLT     loc_803AE2A  ; XREF OUT: 0x0803AE2A:loc_803AE2A
  0803AE10  0121              MOVS    R1, #1
  0803AE12  0091              STR     R1, [SP,#0x20+var_20]
  0803AE14  0F23              MOVS    R3, #0xF
  0803AE16  821E              SUBS    R2, R0, #2
  0803AE18  D2B2              UXTB    R2, R2
  0803AE1A  6078              LDRB    R0, [R4,#1]
  0803AE1C  A0F10F01          SUB.W   R1, R0, #0xF
  0803AE20  C9B2              UXTB    R1, R1
  0803AE22  701C              ADDS    R0, R6, #1
  0803AE24  C0B2              UXTB    R0, R0
  0803AE26  F4F7DFFE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_803AE2A:
  ; XREF IN: 0x0803AE0E(Code_Near_Jump)
  0803AE2A  A878              LDRB    R0, [R5,#2]
  0803AE2C  8019              ADDS    R0, R0, R6
  0803AE2E  C0B2              UXTB    R0, R0
  0803AE30  2978              LDRB    R1, [R5]
  0803AE32  8906              LSLS    R1, R1, #0x1A
  0803AE34  4CBF              ITE MI
  0803AE36  4FF00B0C          MOVMI.W R12, #0xB
  0803AE3A  4FF0050C          MOVPL.W R12, #5
  0803AE3E  0123              MOVS    R3, #1
  0803AE40  FAB2              UXTB    R2, R7
  0803AE42  411E              SUBS    R1, R0, #1
  0803AE44  C9B2              UXTB    R1, R1
  0803AE46  08EBCC00          ADD.W   R0, R8, R12,LSL#3
  0803AE4A  C9F7A4FB          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803AE4E  A878              LDRB    R0, [R5,#2]
  0803AE50  0128              CMP     R0, #1
  0803AE52  07D1              BNE     loc_803AE64  ; XREF OUT: 0x0803AE64:loc_803AE64
  0803AE54  0F22              MOVS    R2, #0xF
  0803AE56  6078              LDRB    R0, [R4,#1]
  0803AE58  A0F10F01          SUB.W   R1, R0, #0xF
  0803AE5C  C9B2              UXTB    R1, R1
  0803AE5E  2078              LDRB    R0, [R4]
  0803AE60  F4F74BF9          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
loc_803AE64:
  ; XREF IN: 0x0803AE52(Code_Near_Jump)
  0803AE64  0423              MOVS    R3, #4
  0803AE66  0122              MOVS    R2, #1
  0803AE68  6078              LDRB    R0, [R4,#1]
  0803AE6A  011F              SUBS    R1, R0, #4
  0803AE6C  C9B2              UXTB    R1, R1
  0803AE6E  2078              LDRB    R0, [R4]
  0803AE70  F5F7F5F8          BL      sub_803005E  ; XREF OUT: 0x0803005E:sub_803005E
  0803AE74  75E0              B       loc_803AF62  ; XREF OUT: 0x0803AF62:loc_803AF62
loc_803AE76:
  ; XREF IN: 0x0803ADCE(Code_Near_Jump)
  0803AE76  0106              LSLS    R1, R0, #0x18
  0803AE78  35D4              BMI     loc_803AEE6  ; XREF OUT: 0x0803AEE6:loc_803AEE6
  0803AE7A  6178              LDRB    R1, [R4,#1]
  0803AE7C  A1F11007          SUB.W   R7, R1, #0x10
  0803AE80  2178              LDRB    R1, [R4]
  0803AE82  95F90320          LDRSB.W R2, [R5,#3]
  0803AE86  5118              ADDS    R1, R2, R1
  0803AE88  891B              SUBS    R1, R1, R6
  0803AE8A  5FFA81F9          UXTB.W  R9, R1
  0803AE8E  8106              LSLS    R1, R0, #0x1A
  0803AE90  4CBF              ITE MI
  0803AE92  0621              MOVMI   R1, #6
  0803AE94  0821              MOVPL   R1, #8
  0803AE96  8006              LSLS    R0, R0, #0x1A
  0803AE98  4CBF              ITE MI
  0803AE9A  0620              MOVMI   R0, #6
  0803AE9C  0020              MOVPL   R0, #0
  0803AE9E  DFF8188B          LDR.W   R8, =unk_804BF34  ; XREF OUT: 0x0803B9B8:off_803B9B8, 0x0804BF34:unk_804BF34
  0803AEA2  0023              MOVS    R3, #0
  0803AEA4  FAB2              UXTB    R2, R7
  0803AEA6  A9EB0101          SUB.W   R1, R9, R1
  0803AEAA  491C              ADDS    R1, R1, #1
  0803AEAC  C9B2              UXTB    R1, R1
  0803AEAE  08EBC000          ADD.W   R0, R8, R0,LSL#3
  0803AEB2  C9F770FB          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803AEB6  AA78              LDRB    R2, [R5,#2]
  0803AEB8  B91C              ADDS    R1, R7, #2
  0803AEBA  C9B2              UXTB    R1, R1
  0803AEBC  4846              MOV     R0, R9
  0803AEBE  F3F7F5FF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803AEC2  A878              LDRB    R0, [R5,#2]
  0803AEC4  4844              ADD     R0, R9
  0803AEC6  C0B2              UXTB    R0, R0
  0803AEC8  2978              LDRB    R1, [R5]
  0803AECA  8906              LSLS    R1, R1, #0x1A
  0803AECC  4CBF              ITE MI
  0803AECE  4FF0070C          MOVMI.W R12, #7
  0803AED2  4FF0010C          MOVPL.W R12, #1
  0803AED6  0023              MOVS    R3, #0
  0803AED8  FAB2              UXTB    R2, R7
  0803AEDA  411E              SUBS    R1, R0, #1
  0803AEDC  C9B2              UXTB    R1, R1
  0803AEDE  08EBCC00          ADD.W   R0, R8, R12,LSL#3
  0803AEE2  C9F758FB          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
loc_803AEE6:
  ; XREF IN: 0x0803AE78(Code_Near_Jump)
  0803AEE6  6078              LDRB    R0, [R4,#1]
  0803AEE8  A0F11007          SUB.W   R7, R0, #0x10
  0803AEEC  2078              LDRB    R0, [R4]
  0803AEEE  95F90410          LDRSB.W R1, [R5,#4]
  0803AEF2  0818              ADDS    R0, R1, R0
  0803AEF4  801B              SUBS    R0, R0, R6
  0803AEF6  C6B2              UXTB    R6, R0
  0803AEF8  2878              LDRB    R0, [R5]
  0803AEFA  8006              LSLS    R0, R0, #0x1A
  0803AEFC  47BF              ITTEE MI
  0803AEFE  0620              MOVMI   R0, #6
  0803AF00  4FF0080C          MOVMI.W R12, #8
  0803AF04  0820              MOVPL   R0, #8
  0803AF06  4FF0020C          MOVPL.W R12, #2
  0803AF0A  DFF8AC8A          LDR.W   R8, =unk_804BF34  ; XREF OUT: 0x0803B9B8:off_803B9B8, 0x0804BF34:unk_804BF34
  0803AF0E  0023              MOVS    R3, #0
  0803AF10  FAB2              UXTB    R2, R7
  0803AF12  301A              SUBS    R0, R6, R0
  0803AF14  411C              ADDS    R1, R0, #1
  0803AF16  C9B2              UXTB    R1, R1
  0803AF18  08EBCC00          ADD.W   R0, R8, R12,LSL#3
  0803AF1C  C9F73BFB          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803AF20  AA78              LDRB    R2, [R5,#2]
  0803AF22  6078              LDRB    R0, [R4,#1]
  0803AF24  A0F10F01          SUB.W   R1, R0, #0xF
  0803AF28  C9B2              UXTB    R1, R1
  0803AF2A  3046              MOV     R0, R6
  0803AF2C  F3F7BEFF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803AF30  A878              LDRB    R0, [R5,#2]
  0803AF32  8019              ADDS    R0, R0, R6
  0803AF34  C0B2              UXTB    R0, R0
  0803AF36  2978              LDRB    R1, [R5]
  0803AF38  8906              LSLS    R1, R1, #0x1A
  0803AF3A  4CBF              ITE MI
  0803AF3C  4FF0090C          MOVMI.W R12, #9
  0803AF40  4FF0030C          MOVPL.W R12, #3
  0803AF44  0023              MOVS    R3, #0
  0803AF46  FAB2              UXTB    R2, R7
  0803AF48  411E              SUBS    R1, R0, #1
  0803AF4A  C9B2              UXTB    R1, R1
  0803AF4C  08EBCC00          ADD.W   R0, R8, R12,LSL#3
  0803AF50  C9F721FB          BL      sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
  0803AF54  0422              MOVS    R2, #4
  0803AF56  6078              LDRB    R0, [R4,#1]
  0803AF58  011F              SUBS    R1, R0, #4
  0803AF5A  C9B2              UXTB    R1, R1
  0803AF5C  2078              LDRB    R0, [R4]
  0803AF5E  F4F7CCF8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
loc_803AF62:
  ; XREF IN: 0x0803AE74(Code_Near_Jump)
  0803AF62  2878              LDRB    R0, [R5]
  0803AF64  C106              LSLS    R1, R0, #0x1B
  0803AF66  12D5              BPL     locret_803AF8E  ; XREF OUT: 0x0803AF8E:locret_803AF8E
  0803AF68  8006              LSLS    R0, R0, #0x1A
  0803AF6A  4CBF              ITE MI
  0803AF6C  0620              MOVMI   R0, #6
  0803AF6E  0820              MOVPL   R0, #8
  0803AF70  0023              MOVS    R3, #0
  0803AF72  FAB2              UXTB    R2, R7
  0803AF74  2178              LDRB    R1, [R4]
  0803AF76  AC78              LDRB    R4, [R5,#2]
  0803AF78  6118              ADDS    R1, R4, R1
  0803AF7A  4018              ADDS    R0, R0, R1
  0803AF7C  411E              SUBS    R1, R0, #1
  0803AF7E  C9B2              UXTB    R1, R1
  0803AF80  DFF8380A          LDR.W   R0, =unk_804B634  ; XREF OUT: 0x0803B9BC:off_803B9BC, 0x0804B634:unk_804B634
  0803AF84  01B0              ADD     SP, SP, #4
  0803AF86  BDE8F043          POP.W   {R4-R9,LR}
  0803AF8A  C9F704BB          B.W     sub_8004596  ; XREF OUT: 0x08004596:sub_8004596
locret_803AF8E:
  ; XREF IN: 0x0803ADB2(Code_Near_Jump), 0x0803AF66(Code_Near_Jump)
  0803AF8E  BDE8F183          POP.W   {R0,R4-R9,PC}
