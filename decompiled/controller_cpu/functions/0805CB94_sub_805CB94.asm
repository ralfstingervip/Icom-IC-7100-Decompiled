; ============================================================================
; Function: sub_805CB94
; Address:  0x0805CB94 - 0x0805CF3C (size=936 bytes, chunks=1)
; Callers (1):
;   <- 0x0804063A (sub_804054E) [Code_Near_Call]
; Callees (7):
;   -> 0x0803AC5C (sub_803AC5C) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x080403BE (sub_80403BE) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; Strings referenced (1):
;   0x0805CF44: '\x0b(Eb'
; ============================================================================

sub_805CB94:
  ; XREF IN: 0x0804063A(Code_Near_Call), 0x08040904(Data_Offset)
  0805CB94  2DE9F04F          PUSH.W  {R4-R11,LR}
  0805CB98  89B0              SUB     SP, SP, #0x24
  0805CB9A  07A8              ADD     R0, SP, #0x48+var_2C
  0805CB9C  0FF2A431          ADR.W   R1, unk_805CF44  ; XREF OUT: 0x0805CF44:unk_805CF44
  0805CBA0  0CC9              LDM     R1!, {R2,R3}  ; XREF OUT: 0x0805CF44:unk_805CF44
  0805CBA2  0CC0              STM     R0!, {R2,R3}
  0805CBA4  05A8              ADD     R0, SP, #0x48+var_34
  0805CBA6  0FF2A431          ADR.W   R1, unk_805CF4C  ; XREF OUT: 0x0805CF4C:unk_805CF4C
  0805CBAA  0CC9              LDM     R1!, {R2,R3}  ; XREF OUT: 0x0805CF4C:unk_805CF4C
  0805CBAC  0CC0              STM     R0!, {R2,R3}
  0805CBAE  0620              MOVS    R0, #6
  0805CBB0  8DF80400          STRB.W  R0, [SP,#0x48+var_44]
  0805CBB4  0320              MOVS    R0, #3
  0805CBB6  8DF80500          STRB.W  R0, [SP,#0x48+var_43]
  0805CBBA  BE20              MOVS    R0, #0xBE
  0805CBBC  8DF80600          STRB.W  R0, [SP,#0x48+var_42]
  0805CBC0  7A20              MOVS    R0, #0x7A ; 'z'
  0805CBC2  8DF80700          STRB.W  R0, [SP,#0x48+var_41]
  0805CBC6  0122              MOVS    R2, #1
  0805CBC8  0221              MOVS    R1, #2
  0805CBCA  01A8              ADD     R0, SP, #0x48+var_44
  0805CBCC  DEF746F8          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  0805CBD0  1E20              MOVS    R0, #0x1E
  0805CBD2  8DF80600          STRB.W  R0, [SP,#0x48+var_42]
  0805CBD6  1D20              MOVS    R0, #0x1D
  0805CBD8  8DF80700          STRB.W  R0, [SP,#0x48+var_41]
  0805CBDC  0724              MOVS    R4, #7
  0805CBDE  0425              MOVS    R5, #4
loc_805CBE0:
  ; XREF IN: 0x0805CBFE(Code_Near_Jump)
  0805CBE0  0A26              MOVS    R6, #0xA
  0805CBE2  0527              MOVS    R7, #5
loc_805CBE4:
  ; XREF IN: 0x0805CBF8(Code_Near_Jump)
  0805CBE4  8DF80460          STRB.W  R6, [SP,#0x48+var_44]
  0805CBE8  8DF80540          STRB.W  R4, [SP,#0x48+var_43]
  0805CBEC  2621              MOVS    R1, #0x26 ; '&'
  0805CBEE  01A8              ADD     R0, SP, #0x48+var_44
  0805CBF0  DDF74CFC          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805CBF4  1D36              ADDS    R6, #0x1D
  0805CBF6  7F1E              SUBS    R7, R7, #1
  0805CBF8  F4D1              BNE     loc_805CBE4  ; XREF OUT: 0x0805CBE4:loc_805CBE4
  0805CBFA  1C34              ADDS    R4, #0x1C
  0805CBFC  6D1E              SUBS    R5, R5, #1
  0805CBFE  EFD1              BNE     loc_805CBE0  ; XREF OUT: 0x0805CBE0:loc_805CBE0
  0805CC00  0020              MOVS    R0, #0
  0805CC02  8DF81200          STRB.W  R0, [SP,#0x48+var_36]
  0805CC06  0120              MOVS    R0, #1
  0805CC08  8DF81100          STRB.W  R0, [SP,#0x48+var_37]
  0805CC0C  DFF8584A          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0805D668:off_805D668, 0x20001044:unk_20001044
  0805CC10  04F24F25          ADDW    R5, R4, #0x24F
  0805CC14  E878              LDRB    R0, [R5,#(byte_20001296 - 0x20001293)]  ; XREF OUT: 0x20001296:byte_20001296
  0805CC16  0006              LSLS    R0, R0, #0x18
  0805CC18  4CBF              ITE MI
  0805CC1A  0320              MOVMI   R0, #3
  0805CC1C  0720              MOVPL   R0, #7
  0805CC1E  8DF80800          STRB.W  R0, [SP,#0x48+var_40]
  0805CC22  05AE              ADD     R6, SP, #0x48+var_34
  0805CC24  A346              MOV     R11, R4
  0805CC26  0427              MOVS    R7, #4
loc_805CC28:
  ; XREF IN: 0x0805CC76(Code_Near_Jump)
  0805CC28  0DF11C08          ADD.W   R8, SP, #0x48+var_2C
  0805CC2C  4FF00509          MOV.W   R9, #5
loc_805CC30:
  ; XREF IN: 0x0805CC70(Code_Near_Jump)
  0805CC30  18F8010B          LDRB.W  R0, [R8],#1
  0805CC34  8DF80400          STRB.W  R0, [SP,#0x48+var_44]
  0805CC38  3078              LDRB    R0, [R6]
  0805CC3A  8DF80500          STRB.W  R0, [SP,#0x48+var_43]
  0805CC3E  1C20              MOVS    R0, #0x1C
  0805CC40  8DF80600          STRB.W  R0, [SP,#0x48+var_42]
  0805CC44  0C20              MOVS    R0, #0xC
  0805CC46  8DF80700          STRB.W  R0, [SP,#0x48+var_41]
  0805CC4A  0BF2532A          ADDW    R10, R11, #0x253
  0805CC4E  0221              MOVS    R1, #2
  0805CC50  5046              MOV     R0, R10
  0805CC52  D3F769F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805CC56  8DF81000          STRB.W  R0, [SP,#0x48+var_38]
  0805CC5A  CDF80CA0          STR.W   R10, [SP,#0x48+var_3C]
  0805CC5E  0022              MOVS    R2, #0
  0805CC60  02A9              ADD     R1, SP, #0x48+var_40
  0805CC62  01A8              ADD     R0, SP, #0x48+var_44
  0805CC64  DDF7B6FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805CC68  0BF1020B          ADD.W   R11, R11, #2
  0805CC6C  B9F10109          SUBS.W  R9, R9, #1
  0805CC70  DED1              BNE     loc_805CC30  ; XREF OUT: 0x0805CC30:loc_805CC30
  0805CC72  761C              ADDS    R6, R6, #1
  0805CC74  7F1E              SUBS    R7, R7, #1
  0805CC76  D7D1              BNE     loc_805CC28  ; XREF OUT: 0x0805CC28:loc_805CC28
  0805CC78  94F84F12          LDRB.W  R1, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805CC7C  6878              LDRB    R0, [R5,#(byte_20001294 - 0x20001293)]  ; XREF OUT: 0x20001294:byte_20001294
  0805CC7E  E3F79EFB          BL      sub_80403BE  ; XREF OUT: 0x080403BE:sub_80403BE
  0805CC82  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CC86  6528              CMP     R0, #0x65 ; 'e'
  0805CC88  1CBF              ITT NE
  0805CC8A  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CC8C  0028              CMPNE   R0, #0
  0805CC8E  07D1              BNE     loc_805CCA0  ; XREF OUT: 0x0805CCA0:loc_805CCA0
  0805CC90  0120              MOVS    R0, #1
  0805CC92  0090              STR     R0, [SP,#0x48+var_48]
  0805CC94  1B23              MOVS    R3, #0x1B
  0805CC96  1C22              MOVS    R2, #0x1C
  0805CC98  0821              MOVS    R1, #8
  0805CC9A  0B20              MOVS    R0, #0xB
  0805CC9C  D2F7A4FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CCA0:
  ; XREF IN: 0x0805CC8E(Code_Near_Jump)
  0805CCA0  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CCA4  6628              CMP     R0, #0x66 ; 'f'
  0805CCA6  1CBF              ITT NE
  0805CCA8  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CCAA  0128              CMPNE   R0, #1
  0805CCAC  07D1              BNE     loc_805CCBE  ; XREF OUT: 0x0805CCBE:loc_805CCBE
  0805CCAE  0120              MOVS    R0, #1
  0805CCB0  0090              STR     R0, [SP,#0x48+var_48]
  0805CCB2  1B23              MOVS    R3, #0x1B
  0805CCB4  1C22              MOVS    R2, #0x1C
  0805CCB6  0821              MOVS    R1, #8
  0805CCB8  2820              MOVS    R0, #0x28 ; '('
  0805CCBA  D2F795FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CCBE:
  ; XREF IN: 0x0805CCAC(Code_Near_Jump)
  0805CCBE  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CCC2  6728              CMP     R0, #0x67 ; 'g'
  0805CCC4  1CBF              ITT NE
  0805CCC6  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CCC8  0228              CMPNE   R0, #2
  0805CCCA  07D1              BNE     loc_805CCDC  ; XREF OUT: 0x0805CCDC:loc_805CCDC
  0805CCCC  0120              MOVS    R0, #1
  0805CCCE  0090              STR     R0, [SP,#0x48+var_48]
  0805CCD0  1B23              MOVS    R3, #0x1B
  0805CCD2  1C22              MOVS    R2, #0x1C
  0805CCD4  0821              MOVS    R1, #8
  0805CCD6  4520              MOVS    R0, #0x45 ; 'E'
  0805CCD8  D2F786FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CCDC:
  ; XREF IN: 0x0805CCCA(Code_Near_Jump)
  0805CCDC  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CCE0  6828              CMP     R0, #0x68 ; 'h'
  0805CCE2  1CBF              ITT NE
  0805CCE4  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CCE6  0328              CMPNE   R0, #3
  0805CCE8  07D1              BNE     loc_805CCFA  ; XREF OUT: 0x0805CCFA:loc_805CCFA
  0805CCEA  0120              MOVS    R0, #1
  0805CCEC  0090              STR     R0, [SP,#0x48+var_48]
  0805CCEE  1B23              MOVS    R3, #0x1B
  0805CCF0  1C22              MOVS    R2, #0x1C
  0805CCF2  0821              MOVS    R1, #8
  0805CCF4  6220              MOVS    R0, #0x62 ; 'b'
  0805CCF6  D2F777FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CCFA:
  ; XREF IN: 0x0805CCE8(Code_Near_Jump)
  0805CCFA  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CCFE  6928              CMP     R0, #0x69 ; 'i'
  0805CD00  1CBF              ITT NE
  0805CD02  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CD04  0428              CMPNE   R0, #4
  0805CD06  07D1              BNE     loc_805CD18  ; XREF OUT: 0x0805CD18:loc_805CD18
  0805CD08  0120              MOVS    R0, #1
  0805CD0A  0090              STR     R0, [SP,#0x48+var_48]
  0805CD0C  1B23              MOVS    R3, #0x1B
  0805CD0E  1C22              MOVS    R2, #0x1C
  0805CD10  0821              MOVS    R1, #8
  0805CD12  7F20              MOVS    R0, #0x7F
  0805CD14  D2F768FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CD18:
  ; XREF IN: 0x0805CD06(Code_Near_Jump)
  0805CD18  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CD1C  6A28              CMP     R0, #0x6A ; 'j'
  0805CD1E  1CBF              ITT NE
  0805CD20  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CD22  0528              CMPNE   R0, #5
  0805CD24  07D1              BNE     loc_805CD36  ; XREF OUT: 0x0805CD36:loc_805CD36
  0805CD26  0120              MOVS    R0, #1
  0805CD28  0090              STR     R0, [SP,#0x48+var_48]
  0805CD2A  1B23              MOVS    R3, #0x1B
  0805CD2C  1C22              MOVS    R2, #0x1C
  0805CD2E  2421              MOVS    R1, #0x24 ; '$'
  0805CD30  0B20              MOVS    R0, #0xB
  0805CD32  D2F759FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CD36:
  ; XREF IN: 0x0805CD24(Code_Near_Jump)
  0805CD36  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CD3A  6B28              CMP     R0, #0x6B ; 'k'
  0805CD3C  1CBF              ITT NE
  0805CD3E  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CD40  0628              CMPNE   R0, #6
  0805CD42  07D1              BNE     loc_805CD54  ; XREF OUT: 0x0805CD54:loc_805CD54
  0805CD44  0120              MOVS    R0, #1
  0805CD46  0090              STR     R0, [SP,#0x48+var_48]
  0805CD48  1B23              MOVS    R3, #0x1B
  0805CD4A  1C22              MOVS    R2, #0x1C
  0805CD4C  2421              MOVS    R1, #0x24 ; '$'
  0805CD4E  2820              MOVS    R0, #0x28 ; '('
  0805CD50  D2F74AFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CD54:
  ; XREF IN: 0x0805CD42(Code_Near_Jump)
  0805CD54  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CD58  6C28              CMP     R0, #0x6C ; 'l'
  0805CD5A  1CBF              ITT NE
  0805CD5C  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CD5E  0728              CMPNE   R0, #7
  0805CD60  07D1              BNE     loc_805CD72  ; XREF OUT: 0x0805CD72:loc_805CD72
  0805CD62  0120              MOVS    R0, #1
  0805CD64  0090              STR     R0, [SP,#0x48+var_48]
  0805CD66  1B23              MOVS    R3, #0x1B
  0805CD68  1C22              MOVS    R2, #0x1C
  0805CD6A  2421              MOVS    R1, #0x24 ; '$'
  0805CD6C  4520              MOVS    R0, #0x45 ; 'E'
  0805CD6E  D2F73BFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CD72:
  ; XREF IN: 0x0805CD60(Code_Near_Jump)
  0805CD72  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CD76  6D28              CMP     R0, #0x6D ; 'm'
  0805CD78  1CBF              ITT NE
  0805CD7A  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CD7C  0828              CMPNE   R0, #8
  0805CD7E  07D1              BNE     loc_805CD90  ; XREF OUT: 0x0805CD90:loc_805CD90
  0805CD80  0120              MOVS    R0, #1
  0805CD82  0090              STR     R0, [SP,#0x48+var_48]
  0805CD84  1B23              MOVS    R3, #0x1B
  0805CD86  1C22              MOVS    R2, #0x1C
  0805CD88  2421              MOVS    R1, #0x24 ; '$'
  0805CD8A  6220              MOVS    R0, #0x62 ; 'b'
  0805CD8C  D2F72CFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CD90:
  ; XREF IN: 0x0805CD7E(Code_Near_Jump)
  0805CD90  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CD94  6E28              CMP     R0, #0x6E ; 'n'
  0805CD96  1CBF              ITT NE
  0805CD98  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CD9A  0928              CMPNE   R0, #9
  0805CD9C  07D1              BNE     loc_805CDAE  ; XREF OUT: 0x0805CDAE:loc_805CDAE
  0805CD9E  0120              MOVS    R0, #1
  0805CDA0  0090              STR     R0, [SP,#0x48+var_48]
  0805CDA2  1B23              MOVS    R3, #0x1B
  0805CDA4  1C22              MOVS    R2, #0x1C
  0805CDA6  2421              MOVS    R1, #0x24 ; '$'
  0805CDA8  7F20              MOVS    R0, #0x7F
  0805CDAA  D2F71DFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CDAE:
  ; XREF IN: 0x0805CD9C(Code_Near_Jump)
  0805CDAE  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CDB2  6F28              CMP     R0, #0x6F ; 'o'
  0805CDB4  1CBF              ITT NE
  0805CDB6  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CDB8  0A28              CMPNE   R0, #0xA
  0805CDBA  07D1              BNE     loc_805CDCC  ; XREF OUT: 0x0805CDCC:loc_805CDCC
  0805CDBC  0120              MOVS    R0, #1
  0805CDBE  0090              STR     R0, [SP,#0x48+var_48]
  0805CDC0  1B23              MOVS    R3, #0x1B
  0805CDC2  1C22              MOVS    R2, #0x1C
  0805CDC4  4021              MOVS    R1, #0x40 ; '@'
  0805CDC6  0B20              MOVS    R0, #0xB
  0805CDC8  D2F70EFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CDCC:
  ; XREF IN: 0x0805CDBA(Code_Near_Jump)
  0805CDCC  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CDD0  7028              CMP     R0, #0x70 ; 'p'
  0805CDD2  1CBF              ITT NE
  0805CDD4  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CDD6  0B28              CMPNE   R0, #0xB
  0805CDD8  07D1              BNE     loc_805CDEA  ; XREF OUT: 0x0805CDEA:loc_805CDEA
  0805CDDA  0120              MOVS    R0, #1
  0805CDDC  0090              STR     R0, [SP,#0x48+var_48]
  0805CDDE  1B23              MOVS    R3, #0x1B
  0805CDE0  1C22              MOVS    R2, #0x1C
  0805CDE2  4021              MOVS    R1, #0x40 ; '@'
  0805CDE4  2820              MOVS    R0, #0x28 ; '('
  0805CDE6  D2F7FFFE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CDEA:
  ; XREF IN: 0x0805CDD8(Code_Near_Jump)
  0805CDEA  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CDEE  7128              CMP     R0, #0x71 ; 'q'
  0805CDF0  1CBF              ITT NE
  0805CDF2  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CDF4  0C28              CMPNE   R0, #0xC
  0805CDF6  07D1              BNE     loc_805CE08  ; XREF OUT: 0x0805CE08:loc_805CE08
  0805CDF8  0120              MOVS    R0, #1
  0805CDFA  0090              STR     R0, [SP,#0x48+var_48]
  0805CDFC  1B23              MOVS    R3, #0x1B
  0805CDFE  1C22              MOVS    R2, #0x1C
  0805CE00  4021              MOVS    R1, #0x40 ; '@'
  0805CE02  4520              MOVS    R0, #0x45 ; 'E'
  0805CE04  D2F7F0FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CE08:
  ; XREF IN: 0x0805CDF6(Code_Near_Jump)
  0805CE08  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CE0C  7228              CMP     R0, #0x72 ; 'r'
  0805CE0E  1CBF              ITT NE
  0805CE10  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CE12  0D28              CMPNE   R0, #0xD
  0805CE14  07D1              BNE     loc_805CE26  ; XREF OUT: 0x0805CE26:loc_805CE26
  0805CE16  0120              MOVS    R0, #1
  0805CE18  0090              STR     R0, [SP,#0x48+var_48]
  0805CE1A  1B23              MOVS    R3, #0x1B
  0805CE1C  1C22              MOVS    R2, #0x1C
  0805CE1E  4021              MOVS    R1, #0x40 ; '@'
  0805CE20  6220              MOVS    R0, #0x62 ; 'b'
  0805CE22  D2F7E1FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CE26:
  ; XREF IN: 0x0805CE14(Code_Near_Jump)
  0805CE26  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CE2A  7328              CMP     R0, #0x73 ; 's'
  0805CE2C  1CBF              ITT NE
  0805CE2E  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CE30  0E28              CMPNE   R0, #0xE
  0805CE32  07D1              BNE     loc_805CE44  ; XREF OUT: 0x0805CE44:loc_805CE44
  0805CE34  0120              MOVS    R0, #1
  0805CE36  0090              STR     R0, [SP,#0x48+var_48]
  0805CE38  1B23              MOVS    R3, #0x1B
  0805CE3A  1C22              MOVS    R2, #0x1C
  0805CE3C  4021              MOVS    R1, #0x40 ; '@'
  0805CE3E  7F20              MOVS    R0, #0x7F
  0805CE40  D2F7D2FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CE44:
  ; XREF IN: 0x0805CE32(Code_Near_Jump)
  0805CE44  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CE48  7428              CMP     R0, #0x74 ; 't'
  0805CE4A  1CBF              ITT NE
  0805CE4C  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CE4E  0F28              CMPNE   R0, #0xF
  0805CE50  07D1              BNE     loc_805CE62  ; XREF OUT: 0x0805CE62:loc_805CE62
  0805CE52  0120              MOVS    R0, #1
  0805CE54  0090              STR     R0, [SP,#0x48+var_48]
  0805CE56  1B23              MOVS    R3, #0x1B
  0805CE58  1C22              MOVS    R2, #0x1C
  0805CE5A  5C21              MOVS    R1, #0x5C ; '\'
  0805CE5C  0B20              MOVS    R0, #0xB
  0805CE5E  D2F7C3FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CE62:
  ; XREF IN: 0x0805CE50(Code_Near_Jump)
  0805CE62  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CE66  7528              CMP     R0, #0x75 ; 'u'
  0805CE68  1CBF              ITT NE
  0805CE6A  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CE6C  1028              CMPNE   R0, #0x10
  0805CE6E  07D1              BNE     loc_805CE80  ; XREF OUT: 0x0805CE80:loc_805CE80
  0805CE70  0120              MOVS    R0, #1
  0805CE72  0090              STR     R0, [SP,#0x48+var_48]
  0805CE74  1B23              MOVS    R3, #0x1B
  0805CE76  1C22              MOVS    R2, #0x1C
  0805CE78  5C21              MOVS    R1, #0x5C ; '\'
  0805CE7A  2820              MOVS    R0, #0x28 ; '('
  0805CE7C  D2F7B4FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CE80:
  ; XREF IN: 0x0805CE6E(Code_Near_Jump)
  0805CE80  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CE84  7628              CMP     R0, #0x76 ; 'v'
  0805CE86  1CBF              ITT NE
  0805CE88  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CE8A  1128              CMPNE   R0, #0x11
  0805CE8C  07D1              BNE     loc_805CE9E  ; XREF OUT: 0x0805CE9E:loc_805CE9E
  0805CE8E  0120              MOVS    R0, #1
  0805CE90  0090              STR     R0, [SP,#0x48+var_48]
  0805CE92  1B23              MOVS    R3, #0x1B
  0805CE94  1C22              MOVS    R2, #0x1C
  0805CE96  5C21              MOVS    R1, #0x5C ; '\'
  0805CE98  4520              MOVS    R0, #0x45 ; 'E'
  0805CE9A  D2F7A5FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CE9E:
  ; XREF IN: 0x0805CE8C(Code_Near_Jump)
  0805CE9E  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CEA2  7728              CMP     R0, #0x77 ; 'w'
  0805CEA4  1CBF              ITT NE
  0805CEA6  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CEA8  1228              CMPNE   R0, #0x12
  0805CEAA  07D1              BNE     loc_805CEBC  ; XREF OUT: 0x0805CEBC:loc_805CEBC
  0805CEAC  0120              MOVS    R0, #1
  0805CEAE  0090              STR     R0, [SP,#0x48+var_48]
  0805CEB0  1B23              MOVS    R3, #0x1B
  0805CEB2  1C22              MOVS    R2, #0x1C
  0805CEB4  5C21              MOVS    R1, #0x5C ; '\'
  0805CEB6  6220              MOVS    R0, #0x62 ; 'b'
  0805CEB8  D2F796FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CEBC:
  ; XREF IN: 0x0805CEAA(Code_Near_Jump)
  0805CEBC  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CEC0  7828              CMP     R0, #0x78 ; 'x'
  0805CEC2  1CBF              ITT NE
  0805CEC4  A878              LDRBNE  R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805CEC6  1328              CMPNE   R0, #0x13
  0805CEC8  07D1              BNE     loc_805CEDA  ; XREF OUT: 0x0805CEDA:loc_805CEDA
  0805CECA  0120              MOVS    R0, #1
  0805CECC  0090              STR     R0, [SP,#0x48+var_48]
  0805CECE  1B23              MOVS    R3, #0x1B
  0805CED0  1C22              MOVS    R2, #0x1C
  0805CED2  5C21              MOVS    R1, #0x5C ; '\'
  0805CED4  7F20              MOVS    R0, #0x7F
  0805CED6  D2F787FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_805CEDA:
  ; XREF IN: 0x0805CEC8(Code_Near_Jump)
  0805CEDA  94F87B02          LDRB.W  R0, [R4,#(byte_200012BF - 0x20001044)]  ; XREF OUT: 0x200012BF:byte_200012BF
  0805CEDE  7928              CMP     R0, #0x79 ; 'y'
  0805CEE0  0BD1              BNE     loc_805CEFA  ; XREF OUT: 0x0805CEFA:loc_805CEFA
  0805CEE2  0120              MOVS    R0, #1
  0805CEE4  0090              STR     R0, [SP,#0x48+var_48]
  0805CEE6  2323              MOVS    R3, #0x23 ; '#'
  0805CEE8  1922              MOVS    R2, #0x19
  0805CEEA  0921              MOVS    R1, #9
  0805CEEC  A420              MOVS    R0, #0xA4
  0805CEEE  D2F77BFE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805CEF2  2723              MOVS    R3, #0x27 ; '''
  0805CEF4  1D22              MOVS    R2, #0x1D
  0805CEF6  0721              MOVS    R1, #7
  0805CEF8  1AE0              B       loc_805CF30  ; XREF OUT: 0x0805CF30:loc_805CF30
loc_805CEFA:
  ; XREF IN: 0x0805CEE0(Code_Near_Jump)
  0805CEFA  7A28              CMP     R0, #0x7A ; 'z'
  0805CEFC  0BD1              BNE     loc_805CF16  ; XREF OUT: 0x0805CF16:loc_805CF16
  0805CEFE  0120              MOVS    R0, #1
  0805CF00  0090              STR     R0, [SP,#0x48+var_48]
  0805CF02  2323              MOVS    R3, #0x23 ; '#'
  0805CF04  1922              MOVS    R2, #0x19
  0805CF06  3521              MOVS    R1, #0x35 ; '5'
  0805CF08  A420              MOVS    R0, #0xA4
  0805CF0A  D2F76DFE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805CF0E  2723              MOVS    R3, #0x27 ; '''
  0805CF10  1D22              MOVS    R2, #0x1D
  0805CF12  3321              MOVS    R1, #0x33 ; '3'
  0805CF14  0CE0              B       loc_805CF30  ; XREF OUT: 0x0805CF30:loc_805CF30
loc_805CF16:
  ; XREF IN: 0x0805CEFC(Code_Near_Jump)
  0805CF16  7B28              CMP     R0, #0x7B ; '{'
  0805CF18  0DD1              BNE     loc_805CF36  ; XREF OUT: 0x0805CF36:loc_805CF36
  0805CF1A  0120              MOVS    R0, #1
  0805CF1C  0090              STR     R0, [SP,#0x48+var_48]
  0805CF1E  1323              MOVS    R3, #0x13
  0805CF20  1922              MOVS    R2, #0x19
  0805CF22  6321              MOVS    R1, #0x63 ; 'c'
  0805CF24  A420              MOVS    R0, #0xA4
  0805CF26  D2F75FFE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805CF2A  1723              MOVS    R3, #0x17
  0805CF2C  1D22              MOVS    R2, #0x1D
  0805CF2E  6121              MOVS    R1, #0x61 ; 'a'
loc_805CF30:
  ; XREF IN: 0x0805CEF8(Code_Near_Jump), 0x0805CF14(Code_Near_Jump)
  0805CF30  A220              MOVS    R0, #0xA2
  0805CF32  D2F766F8          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_805CF36:
  ; XREF IN: 0x0805CF18(Code_Near_Jump)
  0805CF36  09B0              ADD     SP, SP, #0x24 ; '$'
  0805CF38  BDE8F08F          POP.W   {R4-R11,PC}
