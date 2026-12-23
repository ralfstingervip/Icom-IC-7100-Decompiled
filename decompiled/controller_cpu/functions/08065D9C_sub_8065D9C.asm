; ============================================================================
; Function: sub_8065D9C
; Address:  0x08065D9C - 0x08065E5C (size=192 bytes, chunks=1)
; Callees (2):
;   -> 0x0803AC5C (sub_803AC5C) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
; Strings referenced (2):
;   0x08066028: 'SSB TBW'
;   0x08066030: 'WIDE'
; ============================================================================

sub_8065D9C:
  ; XREF IN: 0x08040974(Data_Offset)
  08065D9C  00B5              PUSH    {LR}
  08065D9E  85B0              SUB     SP, SP, #0x14
  08065DA0  3720              MOVS    R0, #0x37 ; '7'
  08065DA2  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08065DA6  5E20              MOVS    R0, #0x5E ; '^'
  08065DA8  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  08065DAC  5C20              MOVS    R0, #0x5C ; '\'
  08065DAE  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  08065DB2  1020              MOVS    R0, #0x10
  08065DB4  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  08065DB8  0122              MOVS    R2, #1
  08065DBA  0021              MOVS    R1, #0
  08065DBC  00A8              ADD     R0, SP, #0x18+var_18
  08065DBE  D4F74DFF          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  08065DC2  3E20              MOVS    R0, #0x3E ; '>'
  08065DC4  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08065DC8  6120              MOVS    R0, #0x61 ; 'a'
  08065DCA  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  08065DCE  2620              MOVS    R0, #0x26 ; '&'
  08065DD0  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  08065DD4  0220              MOVS    R0, #2
  08065DD6  8DF80400          STRB.W  R0, [SP,#0x18+var_14]
  08065DDA  0820              MOVS    R0, #8
  08065DDC  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  08065DE0  0FF24420          ADR.W   R0, aSsbTbw; "SSB TBW"  ; XREF OUT: 0x08066028:aSsbTbw
  08065DE4  0290              STR     R0, [SP,#0x18+var_10]
  08065DE6  0020              MOVS    R0, #0
  08065DE8  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  08065DEC  8DF80E00          STRB.W  R0, [SP,#0x18+var_A]
  08065DF0  0022              MOVS    R2, #0
  08065DF2  01A9              ADD     R1, SP, #0x18+var_14
  08065DF4  00A8              ADD     R0, SP, #0x18+var_18
  08065DF6  D4F7EDFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08065DFA  6A20              MOVS    R0, #0x6A ; 'j'
  08065DFC  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08065E00  6120              MOVS    R0, #0x61 ; 'a'
  08065E02  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  08065E06  2020              MOVS    R0, #0x20 ; ' '
  08065E08  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  08065E0C  0220              MOVS    R0, #2
  08065E0E  8DF80400          STRB.W  R0, [SP,#0x18+var_14]
  08065E12  0120              MOVS    R0, #1
  08065E14  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  08065E18  0020              MOVS    R0, #0
  08065E1A  8DF80E00          STRB.W  R0, [SP,#0x18+var_A]
  08065E1E  7F48              LDR     R0, =unk_20001044  ; XREF OUT: 0x0806601C:off_806601C, 0x20001044:unk_20001044
  08065E20  90F87503          LDRB.W  R0, [R0,#(byte_200013B9 - 0x20001044)]  ; XREF OUT: 0x200013B9:byte_200013B9
  08065E24  18B1              CBZ     R0, loc_8065E2E  ; XREF OUT: 0x08065E2E:loc_8065E2E
  08065E26  0228              CMP     R0, #2
  08065E28  0CD0              BEQ     loc_8065E44  ; XREF OUT: 0x08065E44:loc_8065E44
  08065E2A  06D3              BCC     loc_8065E3A  ; XREF OUT: 0x08065E3A:loc_8065E3A
  08065E2C  14E0              B       loc_8065E58  ; XREF OUT: 0x08065E58:loc_8065E58
loc_8065E2E:
  ; XREF IN: 0x08065E24(Code_Near_Jump)
  08065E2E  0520              MOVS    R0, #5
  08065E30  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  08065E34  0FF2F810          ADR.W   R0, aWide; "WIDE"  ; XREF OUT: 0x08066030:aWide
  08065E38  08E0              B       loc_8065E4C  ; XREF OUT: 0x08065E4C:loc_8065E4C
loc_8065E3A:
  ; XREF IN: 0x08065E2A(Code_Near_Jump)
  08065E3A  0420              MOVS    R0, #4
  08065E3C  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  08065E40  73A0              ADR     R0, unk_8066010  ; XREF OUT: 0x08066010:unk_8066010
  08065E42  03E0              B       loc_8065E4C  ; XREF OUT: 0x08065E4C:loc_8065E4C
loc_8065E44:
  ; XREF IN: 0x08065E28(Code_Near_Jump)
  08065E44  0420              MOVS    R0, #4
  08065E46  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  08065E4A  72A0              ADR     R0, unk_8066014  ; XREF OUT: 0x08066014:unk_8066014
loc_8065E4C:
  ; XREF IN: 0x08065E38(Code_Near_Jump), 0x08065E42(Code_Near_Jump)
  08065E4C  0290              STR     R0, [SP,#0x18+var_10]
  08065E4E  0022              MOVS    R2, #0
  08065E50  01A9              ADD     R1, SP, #0x18+var_14
  08065E52  00A8              ADD     R0, SP, #0x18+var_18
  08065E54  D4F7BEFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8065E58:
  ; XREF IN: 0x08065E2C(Code_Near_Jump)
  08065E58  05B0              ADD     SP, SP, #0x14
  08065E5A  00BD              POP     {PC}
