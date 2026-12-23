; ============================================================================
; Function: sub_8058ED2
; Address:  0x08058ED2 - 0x08058FD0 (size=254 bytes, chunks=1)
; Callers (1):
;   <- 0x08058308 (sub_8058200) [Code_Near_Jump]
; Callees (5):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803C10E (sub_803C10E) [Code_Near_Call]
; Strings referenced (1):
;   0x08058FD0: 'WIDE'
; ============================================================================

sub_8058ED2:
  ; XREF IN: 0x0804089C(Data_Offset)
  08058ED2  F0B5              PUSH    {R4-R7,LR}
  08058ED4  85B0              SUB     SP, SP, #0x14
  08058ED6  0020              MOVS    R0, #0
  08058ED8  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  08058EDC  5820              MOVS    R0, #0x58 ; 'X'
  08058EDE  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  08058EE2  C820              MOVS    R0, #0xC8
  08058EE4  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  08058EE8  0820              MOVS    R0, #8
  08058EEA  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  08058EEE  0220              MOVS    R0, #2
  08058EF0  8DF80400          STRB.W  R0, [SP,#0x28+var_24]
  08058EF4  DFF8D053          LDR.W   R5, =unk_20001044  ; XREF OUT: 0x080592C8:off_80592C8, 0x20001044:unk_20001044
  08058EF8  05F29E04          ADDW    R4, R5, #0x9E
  08058EFC  1421              MOVS    R1, #0x14
  08058EFE  2046              MOV     R0, R4
  08058F00  D6F712FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058F04  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  08058F08  0294              STR     R4, [SP,#0x28+var_20]
  08058F0A  0020              MOVS    R0, #0
  08058F0C  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  08058F10  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  08058F14  0023              MOVS    R3, #0
  08058F16  0122              MOVS    R2, #1
  08058F18  01A9              ADD     R1, SP, #0x28+var_24
  08058F1A  00A8              ADD     R0, SP, #0x28+var_28
  08058F1C  E1F7E1FC          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
  08058F20  DFF8D46C          LDR.W   R6, =unk_804C088  ; XREF OUT: 0x0804C088:unk_804C088, 0x08059BF8:off_8059BF8
  08058F24  0023              MOVS    R3, #0
  08058F26  3246              MOV     R2, R6
  08058F28  6521              MOVS    R1, #0x65 ; 'e'
  08058F2A  4420              MOVS    R0, #0x44 ; 'D'
  08058F2C  E3F7A4F8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08058F30  05F2B204          ADDW    R4, R5, #0xB2
  08058F34  6078              LDRB    R0, [R4,#(byte_200010F7 - 0x200010F6)]  ; XREF OUT: 0x200010F7:byte_200010F7
  08058F36  00F14407          ADD.W   R7, R0, #0x44 ; 'D'
  08058F3A  FFB2              UXTB    R7, R7
  08058F3C  95F8B200          LDRB.W  R0, [R5,#(byte_200010F6 - 0x20001044)]  ; XREF OUT: 0x200010F6:byte_200010F6
  08058F40  70B1              CBZ     R0, loc_8058F60  ; XREF OUT: 0x08058F60:loc_8058F60
  08058F42  0023              MOVS    R3, #0
  08058F44  06F10802          ADD.W   R2, R6, #8
  08058F48  5E21              MOVS    R1, #0x5E ; '^'
  08058F4A  781F              SUBS    R0, R7, #5
  08058F4C  C0B2              UXTB    R0, R0
  08058F4E  E3F793F8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08058F52  0023              MOVS    R3, #0
  08058F54  06F11002          ADD.W   R2, R6, #0x10
  08058F58  6521              MOVS    R1, #0x65 ; 'e'
  08058F5A  3846              MOV     R0, R7
  08058F5C  E3F78CF8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8058F60:
  ; XREF IN: 0x08058F40(Code_Near_Jump)
  08058F60  A320              MOVS    R0, #0xA3
  08058F62  8DF80000          STRB.W  R0, [SP,#0x28+var_28]
  08058F66  6520              MOVS    R0, #0x65 ; 'e'
  08058F68  8DF80100          STRB.W  R0, [SP,#0x28+var_27]
  08058F6C  2220              MOVS    R0, #0x22 ; '"'
  08058F6E  8DF80200          STRB.W  R0, [SP,#0x28+var_26]
  08058F72  0020              MOVS    R0, #0
  08058F74  8DF80300          STRB.W  R0, [SP,#0x28+var_25]
  08058F78  0220              MOVS    R0, #2
  08058F7A  8DF80400          STRB.W  R0, [SP,#0x28+var_24]
  08058F7E  0120              MOVS    R0, #1
  08058F80  8DF80D00          STRB.W  R0, [SP,#0x28+var_1B]
  08058F84  0020              MOVS    R0, #0
  08058F86  8DF80E00          STRB.W  R0, [SP,#0x28+var_1A]
  08058F8A  A078              LDRB    R0, [R4,#(byte_200010F8 - 0x200010F6)]  ; XREF OUT: 0x200010F8:byte_200010F8
  08058F8C  0128              CMP     R0, #1
  08058F8E  06D0              BEQ     loc_8058F9E  ; XREF OUT: 0x08058F9E:loc_8058F9E
  08058F90  1AD3              BCC     loc_8058FC8  ; XREF OUT: 0x08058FC8:loc_8058FC8
  08058F92  0328              CMP     R0, #3
  08058F94  09D0              BEQ     loc_8058FAA  ; XREF OUT: 0x08058FAA:loc_8058FAA
  08058F96  04D3              BCC     loc_8058FA2  ; XREF OUT: 0x08058FA2:loc_8058FA2
  08058F98  0428              CMP     R0, #4
  08058F9A  08D0              BEQ     loc_8058FAE  ; XREF OUT: 0x08058FAE:loc_8058FAE
  08058F9C  14E0              B       loc_8058FC8  ; XREF OUT: 0x08058FC8:loc_8058FC8
loc_8058F9E:
  ; XREF IN: 0x08058F8E(Code_Near_Jump)
  08058F9E  C6A4              ADR     R4, unk_80592B8  ; XREF OUT: 0x080592B8:unk_80592B8
  08058FA0  06E0              B       loc_8058FB0  ; XREF OUT: 0x08058FB0:loc_8058FB0
loc_8058FA2:
  ; XREF IN: 0x08058F96(Code_Near_Jump)
  08058FA2  0FF22C04          ADR.W   R4, aWide_0; "WIDE"  ; XREF OUT: 0x08058FD0:aWide_0
  08058FA6  0521              MOVS    R1, #5
  08058FA8  03E0              B       loc_8058FB2  ; XREF OUT: 0x08058FB2:loc_8058FB2
loc_8058FAA:
  ; XREF IN: 0x08058F94(Code_Near_Jump)
  08058FAA  C4A4              ADR     R4, unk_80592BC  ; XREF OUT: 0x080592BC:unk_80592BC
  08058FAC  00E0              B       loc_8058FB0  ; XREF OUT: 0x08058FB0:loc_8058FB0
loc_8058FAE:
  ; XREF IN: 0x08058F9A(Code_Near_Jump)
  08058FAE  C4A4              ADR     R4, unk_80592C0  ; XREF OUT: 0x080592C0:unk_80592C0
loc_8058FB0:
  ; XREF IN: 0x08058FA0(Code_Near_Jump), 0x08058FAC(Code_Near_Jump)
  08058FB0  0421              MOVS    R1, #4
loc_8058FB2:
  ; XREF IN: 0x08058FA8(Code_Near_Jump)
  08058FB2  2046              MOV     R0, R4
  08058FB4  D6F7B8FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058FB8  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  08058FBC  0294              STR     R4, [SP,#0x28+var_20]
  08058FBE  0022              MOVS    R2, #0
  08058FC0  01A9              ADD     R1, SP, #0x28+var_24
  08058FC2  00A8              ADD     R0, SP, #0x28+var_28
  08058FC4  E1F706FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8058FC8:
  ; XREF IN: 0x08058308(Code_Near_Jump), 0x08058F90(Code_Near_Jump), 0x08058F9C(Code_Near_Jump)
  08058FC8  E3F7A1F8          BL      sub_803C10E  ; XREF OUT: 0x0803C10E:sub_803C10E
  08058FCC  05B0              ADD     SP, SP, #0x14
  08058FCE  F0BD              POP     {R4-R7,PC}
