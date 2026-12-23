; ============================================================================
; Function: sub_8065E5C
; Address:  0x08065E5C - 0x08065F4E (size=242 bytes, chunks=1)
; Callers (1):
;   <- 0x080406B6 (sub_804054E) [Code_Near_Call]
; Callees (3):
;   -> 0x0803AC5C (sub_803AC5C) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08030046 (sub_8030046) [Code_Near_Call]
; ============================================================================

sub_8065E5C:
  ; XREF IN: 0x080406B6(Code_Near_Call), 0x0804097C(Data_Offset)
  08065E5C  00B5              PUSH    {LR}
  08065E5E  85B0              SUB     SP, SP, #0x14
  08065E60  4120              MOVS    R0, #0x41 ; 'A'
  08065E62  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08065E66  5E20              MOVS    R0, #0x5E ; '^'
  08065E68  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  08065E6C  4820              MOVS    R0, #0x48 ; 'H'
  08065E6E  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  08065E72  1020              MOVS    R0, #0x10
  08065E74  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  08065E78  0122              MOVS    R2, #1
  08065E7A  0021              MOVS    R1, #0
  08065E7C  00A8              ADD     R0, SP, #0x18+var_18
  08065E7E  D4F7EDFE          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  08065E82  4820              MOVS    R0, #0x48 ; 'H'
  08065E84  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08065E88  6120              MOVS    R0, #0x61 ; 'a'
  08065E8A  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  08065E8E  1020              MOVS    R0, #0x10
  08065E90  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  08065E94  0220              MOVS    R0, #2
  08065E96  8DF80400          STRB.W  R0, [SP,#0x18+var_14]
  08065E9A  0420              MOVS    R0, #4
  08065E9C  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  08065EA0  5DA0              ADR     R0, unk_8066018  ; XREF OUT: 0x08066018:unk_8066018
  08065EA2  0290              STR     R0, [SP,#0x18+var_10]
  08065EA4  0020              MOVS    R0, #0
  08065EA6  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  08065EAA  8DF80E00          STRB.W  R0, [SP,#0x18+var_A]
  08065EAE  0022              MOVS    R2, #0
  08065EB0  01A9              ADD     R1, SP, #0x18+var_14
  08065EB2  00A8              ADD     R0, SP, #0x18+var_18
  08065EB4  D4F78EFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08065EB8  5B20              MOVS    R0, #0x5B ; '['
  08065EBA  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08065EBE  6120              MOVS    R0, #0x61 ; 'a'
  08065EC0  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  08065EC4  2520              MOVS    R0, #0x25 ; '%'
  08065EC6  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  08065ECA  0220              MOVS    R0, #2
  08065ECC  8DF80400          STRB.W  R0, [SP,#0x18+var_14]
  08065ED0  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  08065ED4  0020              MOVS    R0, #0
  08065ED6  8DF80E00          STRB.W  R0, [SP,#0x18+var_A]
  08065EDA  0720              MOVS    R0, #7
  08065EDC  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  08065EE0  5048              LDR     R0, =byte_200013B9  ; XREF OUT: 0x08066024:off_8066024, 0x200013B9:byte_200013B9
  08065EE2  0290              STR     R0, [SP,#0x18+var_10]
  08065EE4  0721              MOVS    R1, #7
  08065EE6  CAF7AEF8          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  08065EEA  29E0              B       loc_8065F40  ; XREF OUT: 0x08065F40:loc_8065F40
loc_8065EEC:
  ; XREF IN: 0x08040984(Data_Offset)
  08065EEC  00B5              PUSH    {LR}
  08065EEE  85B0              SUB     SP, SP, #0x14
  08065EF0  3E20              MOVS    R0, #0x3E ; '>'
  08065EF2  8DF80000          STRB.W  R0, [SP,#0x30+var_30]
  08065EF6  5E20              MOVS    R0, #0x5E ; '^'
  08065EF8  8DF80100          STRB.W  R0, [SP,#0x30+var_2F]
  08065EFC  4D20              MOVS    R0, #0x4D ; 'M'
  08065EFE  8DF80200          STRB.W  R0, [SP,#0x30+var_2E]
  08065F02  1020              MOVS    R0, #0x10
  08065F04  8DF80300          STRB.W  R0, [SP,#0x30+var_2D]
  08065F08  0122              MOVS    R2, #1
  08065F0A  0021              MOVS    R1, #0
  08065F0C  00A8              ADD     R0, SP, #0x30+var_30
  08065F0E  D4F7A5FE          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  08065F12  4520              MOVS    R0, #0x45 ; 'E'
  08065F14  8DF80000          STRB.W  R0, [SP,#0x30+var_30]
  08065F18  6120              MOVS    R0, #0x61 ; 'a'
  08065F1A  8DF80100          STRB.W  R0, [SP,#0x30+var_2F]
  08065F1E  3E20              MOVS    R0, #0x3E ; '>'
  08065F20  8DF80200          STRB.W  R0, [SP,#0x30+var_2E]
  08065F24  0220              MOVS    R0, #2
  08065F26  8DF80400          STRB.W  R0, [SP,#0x30+var_2C]
  08065F2A  0C20              MOVS    R0, #0xC
  08065F2C  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  08065F30  0FF20410          ADR.W   R0, unk_8066038  ; XREF OUT: 0x08066038:unk_8066038
  08065F34  0290              STR     R0, [SP,#0x30+var_28]
  08065F36  0020              MOVS    R0, #0
  08065F38  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  08065F3C  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
loc_8065F40:
  ; XREF IN: 0x08065EEA(Code_Near_Jump)
  08065F40  0022              MOVS    R2, #0
  08065F42  01A9              ADD     R1, SP, #0x18+var_14
  08065F44  00A8              ADD     R0, SP, #0x18+var_18
  08065F46  D4F745FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08065F4A  05B0              ADD     SP, SP, #0x14
  08065F4C  00BD              POP     {PC}
