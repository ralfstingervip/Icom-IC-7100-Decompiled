; ============================================================================
; Function: sub_803EC18
; Address:  0x0803EC18 - 0x0803EE22 (size=522 bytes, chunks=1)
; Callers (1):
;   <- 0x0803F444 (sub_803F40C) [Code_Near_Jump]
; Callees (5):
;   -> 0x080306A8 (sub_8030688) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A76A (sub_803A76A) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
; Strings referenced (2):
;   0x0803EE70: 'RX MESSAGE:'
;   0x0803EE8C: 'RX TIME:'
; ============================================================================

sub_803EC18:
  ; XREF IN: 0x0803F444(Code_Near_Jump)
  0803EC18  30B5              PUSH    {R4,R5,LR}
  0803EC1A  93B0              SUB     SP, SP, #0x4C
  0803EC1C  0546              MOV     R5, R0
  0803EC1E  1446              MOV     R4, R2
  0803EC20  04A8              ADD     R0, SP, #0x58+var_48
  0803EC22  0FF21421          ADR.W   R1, unk_803EE38  ; XREF OUT: 0x0803EE38:unk_803EE38
  0803EC26  3822              MOVS    R2, #0x38 ; '8'
  0803EC28  F1F73EFD          BL      loc_80306A8  ; XREF OUT: 0x080306A8:loc_80306A8
  0803EC2C  002C              CMP     R4, #0
  0803EC2E  00F0F680          BEQ.W   loc_803EE1E  ; XREF OUT: 0x0803EE1E:loc_803EE1E
  0803EC32  0520              MOVS    R0, #5
  0803EC34  8DF80000          STRB.W  R0, [SP,#0x58+var_58]
  0803EC38  1420              MOVS    R0, #0x14
  0803EC3A  8DF80100          STRB.W  R0, [SP,#0x58+var_57]
  0803EC3E  5A20              MOVS    R0, #0x5A ; 'Z'
  0803EC40  8DF80200          STRB.W  R0, [SP,#0x58+var_56]
  0803EC44  0C20              MOVS    R0, #0xC
  0803EC46  8DF80300          STRB.W  R0, [SP,#0x58+var_55]
  0803EC4A  0020              MOVS    R0, #0
  0803EC4C  8DF80D00          STRB.W  R0, [SP,#0x58+var_4B]
  0803EC50  8DF80E00          STRB.W  R0, [SP,#0x58+var_4A]
  0803EC54  8DF80450          STRB.W  R5, [SP,#0x58+var_54]
  0803EC58  032D              CMP     R5, #3
  0803EC5A  02BF              ITTT EQ
  0803EC5C  0C20              MOVEQ   R0, #0xC
  0803EC5E  8DF80C00          STRBEQ.W R0, [SP,#0x58+var_4C]
  0803EC62  0FF20C20          ADREQ.W R0, aRxMessage; "RX MESSAGE:"  ; XREF OUT: 0x0803EE70:aRxMessage
  0803EC66  04D0              BEQ     loc_803EC72  ; XREF OUT: 0x0803EC72:loc_803EC72
  0803EC68  1020              MOVS    R0, #0x10
  0803EC6A  8DF80C00          STRB.W  R0, [SP,#0x58+var_4C]
  0803EC6E  0FF20C20          ADR.W   R0, unk_803EE7C  ; XREF OUT: 0x0803EE7C:unk_803EE7C
loc_803EC72:
  ; XREF IN: 0x0803EC66(Code_Near_Jump)
  0803EC72  0290              STR     R0, [SP,#0x58+var_50]
  0803EC74  0022              MOVS    R2, #0
  0803EC76  01A9              ADD     R1, SP, #0x58+var_54
  0803EC78  00A8              ADD     R0, SP, #0x58+var_58
  0803EC7A  FBF7ABFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803EC7E  0F20              MOVS    R0, #0xF
  0803EC80  8DF80000          STRB.W  R0, [SP,#0x58+var_58]
  0803EC84  2420              MOVS    R0, #0x24 ; '$'
  0803EC86  8DF80100          STRB.W  R0, [SP,#0x58+var_57]
  0803EC8A  9020              MOVS    R0, #0x90
  0803EC8C  8DF80200          STRB.W  R0, [SP,#0x58+var_56]
  0803EC90  0C20              MOVS    R0, #0xC
  0803EC92  8DF80300          STRB.W  R0, [SP,#0x58+var_55]
  0803EC96  0020              MOVS    R0, #0
  0803EC98  8DF80D00          STRB.W  R0, [SP,#0x58+var_4B]
  0803EC9C  8DF80E00          STRB.W  R0, [SP,#0x58+var_4A]
  0803ECA0  DFF84407          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x0803F3E8:off_803F3E8, 0x20001044:unk_20001044
  0803ECA4  407A              LDRB    R0, [R0,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803ECA6  0006              LSLS    R0, R0, #0x18
  0803ECA8  54BF              ITE PL
  0803ECAA  0320              MOVPL   R0, #3
  0803ECAC  0620              MOVMI   R0, #6
  0803ECAE  8DF80400          STRB.W  R0, [SP,#0x58+var_54]
  0803ECB2  1421              MOVS    R1, #0x14
  0803ECB4  04F10900          ADD.W   R0, R4, #9
  0803ECB8  F1F736F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803ECBC  8DF80C00          STRB.W  R0, [SP,#0x58+var_4C]
  0803ECC0  04F20900          ADDW    R0, R4, #9
  0803ECC4  0290              STR     R0, [SP,#0x58+var_50]
  0803ECC6  0123              MOVS    R3, #1
  0803ECC8  0222              MOVS    R2, #2
  0803ECCA  01A9              ADD     R1, SP, #0x58+var_54
  0803ECCC  00A8              ADD     R0, SP, #0x58+var_58
  0803ECCE  FBF74CFD          BL      sub_803A76A  ; XREF OUT: 0x0803A76A:sub_803A76A
  0803ECD2  0520              MOVS    R0, #5
  0803ECD4  8DF80000          STRB.W  R0, [SP,#0x58+var_58]
  0803ECD8  4420              MOVS    R0, #0x44 ; 'D'
  0803ECDA  8DF80100          STRB.W  R0, [SP,#0x58+var_57]
  0803ECDE  3720              MOVS    R0, #0x37 ; '7'
  0803ECE0  8DF80200          STRB.W  R0, [SP,#0x58+var_56]
  0803ECE4  0C20              MOVS    R0, #0xC
  0803ECE6  8DF80300          STRB.W  R0, [SP,#0x58+var_55]
  0803ECEA  0020              MOVS    R0, #0
  0803ECEC  8DF80D00          STRB.W  R0, [SP,#0x58+var_4B]
  0803ECF0  8DF80E00          STRB.W  R0, [SP,#0x58+var_4A]
  0803ECF4  8DF80450          STRB.W  R5, [SP,#0x58+var_54]
  0803ECF8  032D              CMP     R5, #3
  0803ECFA  02BF              ITTT EQ
  0803ECFC  0920              MOVEQ   R0, #9
  0803ECFE  8DF80C00          STRBEQ.W R0, [SP,#0x58+var_4C]
  0803ED02  0FF28810          ADREQ.W R0, aRxTime; "RX TIME:"  ; XREF OUT: 0x0803EE8C:aRxTime
  0803ED06  04D0              BEQ     loc_803ED12  ; XREF OUT: 0x0803ED12:loc_803ED12
  0803ED08  0A20              MOVS    R0, #0xA
  0803ED0A  8DF80C00          STRB.W  R0, [SP,#0x58+var_4C]
  0803ED0E  0FF28810          ADR.W   R0, unk_803EE98  ; XREF OUT: 0x0803EE98:unk_803EE98
loc_803ED12:
  ; XREF IN: 0x0803ED06(Code_Near_Jump)
  0803ED12  0290              STR     R0, [SP,#0x58+var_50]
  0803ED14  0022              MOVS    R2, #0
  0803ED16  01A9              ADD     R1, SP, #0x58+var_54
  0803ED18  00A8              ADD     R0, SP, #0x58+var_58
  0803ED1A  FBF75BFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803ED1E  0F20              MOVS    R0, #0xF
  0803ED20  8DF80000          STRB.W  R0, [SP,#0x58+var_58]
  0803ED24  5420              MOVS    R0, #0x54 ; 'T'
  0803ED26  8DF80100          STRB.W  R0, [SP,#0x58+var_57]
  0803ED2A  4C20              MOVS    R0, #0x4C ; 'L'
  0803ED2C  8DF80200          STRB.W  R0, [SP,#0x58+var_56]
  0803ED30  0C20              MOVS    R0, #0xC
  0803ED32  8DF80300          STRB.W  R0, [SP,#0x58+var_55]
  0803ED36  0020              MOVS    R0, #0
  0803ED38  8DF80D00          STRB.W  R0, [SP,#0x58+var_4B]
  0803ED3C  8DF80E00          STRB.W  R0, [SP,#0x58+var_4A]
  0803ED40  0320              MOVS    R0, #3
  0803ED42  8DF80400          STRB.W  R0, [SP,#0x58+var_54]
  0803ED46  0A21              MOVS    R1, #0xA
  0803ED48  04F11D00          ADD.W   R0, R4, #0x1D
  0803ED4C  F0F7ECFF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803ED50  8DF80C00          STRB.W  R0, [SP,#0x58+var_4C]
  0803ED54  04F21D00          ADDW    R0, R4, #0x1D
  0803ED58  0290              STR     R0, [SP,#0x58+var_50]
  0803ED5A  0022              MOVS    R2, #0
  0803ED5C  01A9              ADD     R1, SP, #0x58+var_54
  0803ED5E  00A8              ADD     R0, SP, #0x58+var_58
  0803ED60  FBF738FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803ED64  5B20              MOVS    R0, #0x5B ; '['
  0803ED66  8DF80000          STRB.W  R0, [SP,#0x58+var_58]
  0803ED6A  5420              MOVS    R0, #0x54 ; 'T'
  0803ED6C  8DF80100          STRB.W  R0, [SP,#0x58+var_57]
  0803ED70  2320              MOVS    R0, #0x23 ; '#'
  0803ED72  8DF80200          STRB.W  R0, [SP,#0x58+var_56]
  0803ED76  0C20              MOVS    R0, #0xC
  0803ED78  8DF80300          STRB.W  R0, [SP,#0x58+var_55]
  0803ED7C  0020              MOVS    R0, #0
  0803ED7E  8DF80D00          STRB.W  R0, [SP,#0x58+var_4B]
  0803ED82  8DF80450          STRB.W  R5, [SP,#0x58+var_54]
  0803ED86  8DF80E00          STRB.W  R0, [SP,#0x58+var_4A]
  0803ED8A  94F82700          LDRB.W  R0, [R4,#0x27]
  0803ED8E  18B3              CBZ     R0, loc_803EDD8  ; XREF OUT: 0x0803EDD8:loc_803EDD8
  0803ED90  032D              CMP     R5, #3
  0803ED92  04A9              ADD     R1, SP, #0x58+var_48
  0803ED94  01EB8000          ADD.W   R0, R1, R0,LSL#2
  0803ED98  0DD1              BNE     loc_803EDB6  ; XREF OUT: 0x0803EDB6:loc_803EDB6
  0803ED9A  50F8040C          LDR.W   R0, [R0,#-4]
  0803ED9E  F1F7BDFC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0803EDA2  8DF80C00          STRB.W  R0, [SP,#0x58+var_4C]
  0803EDA6  94F82700          LDRB.W  R0, [R4,#0x27]
  0803EDAA  04A9              ADD     R1, SP, #0x58+var_48
  0803EDAC  01EB8000          ADD.W   R0, R1, R0,LSL#2
  0803EDB0  50F8040C          LDR.W   R0, [R0,#-4]
  0803EDB4  0AE0              B       loc_803EDCC  ; XREF OUT: 0x0803EDCC:loc_803EDCC
loc_803EDB6:
  ; XREF IN: 0x0803ED98(Code_Near_Jump)
  0803EDB6  8069              LDR     R0, [R0,#0x18]
  0803EDB8  F1F7B0FC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0803EDBC  8DF80C00          STRB.W  R0, [SP,#0x58+var_4C]
  0803EDC0  94F82700          LDRB.W  R0, [R4,#0x27]
  0803EDC4  04A9              ADD     R1, SP, #0x58+var_48
  0803EDC6  01EB8000          ADD.W   R0, R1, R0,LSL#2
  0803EDCA  8069              LDR     R0, [R0,#0x18]
loc_803EDCC:
  ; XREF IN: 0x0803EDB4(Code_Near_Jump)
  0803EDCC  0290              STR     R0, [SP,#0x58+var_50]
  0803EDCE  0022              MOVS    R2, #0
  0803EDD0  01A9              ADD     R1, SP, #0x58+var_54
  0803EDD2  00A8              ADD     R0, SP, #0x58+var_58
  0803EDD4  FBF7FEFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803EDD8:
  ; XREF IN: 0x0803ED8E(Code_Near_Jump)
  0803EDD8  0F20              MOVS    R0, #0xF
  0803EDDA  8DF80000          STRB.W  R0, [SP,#0x58+var_58]
  0803EDDE  6420              MOVS    R0, #0x64 ; 'd'
  0803EDE0  8DF80100          STRB.W  R0, [SP,#0x58+var_57]
  0803EDE4  3820              MOVS    R0, #0x38 ; '8'
  0803EDE6  8DF80200          STRB.W  R0, [SP,#0x58+var_56]
  0803EDEA  0C20              MOVS    R0, #0xC
  0803EDEC  8DF80300          STRB.W  R0, [SP,#0x58+var_55]
  0803EDF0  0020              MOVS    R0, #0
  0803EDF2  8DF80D00          STRB.W  R0, [SP,#0x58+var_4B]
  0803EDF6  8DF80E00          STRB.W  R0, [SP,#0x58+var_4A]
  0803EDFA  0320              MOVS    R0, #3
  0803EDFC  8DF80400          STRB.W  R0, [SP,#0x58+var_54]
  0803EE00  0821              MOVS    R1, #8
  0803EE02  04F12800          ADD.W   R0, R4, #0x28 ; '('
  0803EE06  F0F78FFF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803EE0A  8DF80C00          STRB.W  R0, [SP,#0x58+var_4C]
  0803EE0E  04F22800          ADDW    R0, R4, #0x28 ; '('
  0803EE12  0290              STR     R0, [SP,#0x58+var_50]
  0803EE14  0022              MOVS    R2, #0
  0803EE16  01A9              ADD     R1, SP, #0x58+var_54
  0803EE18  00A8              ADD     R0, SP, #0x58+var_58
  0803EE1A  FBF7DBFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803EE1E:
  ; XREF IN: 0x0803EC2E(Code_Near_Jump)
  0803EE1E  13B0              ADD     SP, SP, #0x4C ; 'L'
  0803EE20  30BD              POP     {R4,R5,PC}
