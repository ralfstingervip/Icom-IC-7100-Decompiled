; ============================================================================
; Function: sub_8044E3A
; Address:  0x08044E3A - 0x08044F64 (size=298 bytes, chunks=1)
; Callers (1):
;   <- 0x08045092 (sub_8045078) [Code_Near_Jump]
; ============================================================================

sub_8044E3A:
  ; XREF IN: 0x08045092(Code_Near_Jump)
  08044E3A  8B48              LDR     R0, =byte_20001FAC  ; XREF OUT: 0x08045068:off_8045068, 0x20001FAC:byte_20001FAC
  08044E3C  0178              LDRB    R1, [R0]  ; XREF OUT: 0x20001FAC:byte_20001FAC
  08044E3E  01B9              CBNZ    R1, loc_8044E42  ; XREF OUT: 0x08044E42:loc_8044E42
  08044E40  7047              BX      LR
loc_8044E42:
  ; XREF IN: 0x08044E3E(Code_Near_Jump)
  08044E42  18B4              PUSH    {R3,R4}
  08044E44  8949              LDR     R1, =word_20001F10  ; XREF OUT: 0x0804506C:off_804506C, 0x20001F10:word_20001F10
  08044E46  0A88              LDRH    R2, [R1]  ; XREF OUT: 0x20001F10:word_20001F10
  08044E48  0092              STR     R2, [SP,#8+var_8]
  08044E4A  9DF80120          LDRB.W  R2, [SP,#8+var_8+1]
  08044E4E  521C              ADDS    R2, R2, #1
  08044E50  8DF80120          STRB.W  R2, [SP,#8+var_8+1]
  08044E54  9DF80020          LDRB.W  R2, [SP,#8+var_8]
  08044E58  521C              ADDS    R2, R2, #1
  08044E5A  8DF80020          STRB.W  R2, [SP,#8+var_8]
  08044E5E  00AA              ADD     R2, SP, #8+var_8
  08044E60  1388              LDRH    R3, [R2,#8+var_8]
  08044E62  0B80              STRH    R3, [R1]  ; XREF OUT: 0x20001F10:word_20001F10
  08044E64  4A88              LDRH    R2, [R1,#(word_20001F12 - 0x20001F10)]  ; XREF OUT: 0x20001F12:word_20001F12
  08044E66  0092              STR     R2, [SP,#8+var_8]
  08044E68  9DF80120          LDRB.W  R2, [SP,#8+var_8+1]
  08044E6C  521C              ADDS    R2, R2, #1
  08044E6E  8DF80120          STRB.W  R2, [SP,#8+var_8+1]
  08044E72  9DF80020          LDRB.W  R2, [SP,#8+var_8]
  08044E76  521C              ADDS    R2, R2, #1
  08044E78  8DF80020          STRB.W  R2, [SP,#8+var_8]
  08044E7C  8A1C              ADDS    R2, R1, #2
  08044E7E  00AB              ADD     R3, SP, #8+var_8
  08044E80  1C88              LDRH    R4, [R3,#8+var_8]
  08044E82  1480              STRH    R4, [R2]  ; XREF OUT: 0x20001F12:word_20001F12
  08044E84  8A88              LDRH    R2, [R1,#(word_20001F14 - 0x20001F10)]  ; XREF OUT: 0x20001F14:word_20001F14
  08044E86  0092              STR     R2, [SP,#8+var_8]
  08044E88  9DF80120          LDRB.W  R2, [SP,#8+var_8+1]
  08044E8C  521C              ADDS    R2, R2, #1
  08044E8E  8DF80120          STRB.W  R2, [SP,#8+var_8+1]
  08044E92  9DF80020          LDRB.W  R2, [SP,#8+var_8]
  08044E96  521C              ADDS    R2, R2, #1
  08044E98  8DF80020          STRB.W  R2, [SP,#8+var_8]
  08044E9C  0A1D              ADDS    R2, R1, #4
  08044E9E  1C88              LDRH    R4, [R3,#8+var_8]
  08044EA0  1480              STRH    R4, [R2]  ; XREF OUT: 0x20001F14:word_20001F14
  08044EA2  CA88              LDRH    R2, [R1,#(word_20001F16 - 0x20001F10)]  ; XREF OUT: 0x20001F16:word_20001F16
  08044EA4  0092              STR     R2, [SP,#8+var_8]
  08044EA6  9DF80120          LDRB.W  R2, [SP,#8+var_8+1]
  08044EAA  521C              ADDS    R2, R2, #1
  08044EAC  8DF80120          STRB.W  R2, [SP,#8+var_8+1]
  08044EB0  9DF80020          LDRB.W  R2, [SP,#8+var_8]
  08044EB4  521C              ADDS    R2, R2, #1
  08044EB6  8DF80020          STRB.W  R2, [SP,#8+var_8]
  08044EBA  8A1D              ADDS    R2, R1, #6
  08044EBC  1C88              LDRH    R4, [R3,#8+var_8]
  08044EBE  1480              STRH    R4, [R2]  ; XREF OUT: 0x20001F16:word_20001F16
  08044EC0  0A89              LDRH    R2, [R1,#(word_20001F18 - 0x20001F10)]  ; XREF OUT: 0x20001F18:word_20001F18
  08044EC2  0092              STR     R2, [SP,#8+var_8]
  08044EC4  9DF80120          LDRB.W  R2, [SP,#8+var_8+1]
  08044EC8  521C              ADDS    R2, R2, #1
  08044ECA  8DF80120          STRB.W  R2, [SP,#8+var_8+1]
  08044ECE  9DF80020          LDRB.W  R2, [SP,#8+var_8]
  08044ED2  521C              ADDS    R2, R2, #1
  08044ED4  8DF80020          STRB.W  R2, [SP,#8+var_8]
  08044ED8  00AA              ADD     R2, SP, #8+var_8
  08044EDA  1388              LDRH    R3, [R2,#8+var_8]
  08044EDC  21F8083F          STRH.W  R3, [R1,#(word_20001F18 - 0x20001F10)]!  ; XREF OUT: 0x20001F18:word_20001F18
  08044EE0  4178              LDRB    R1, [R0,#(byte_20001FAD - 0x20001FAC)]  ; XREF OUT: 0x20001FAD:byte_20001FAD
  08044EE2  491C              ADDS    R1, R1, #1
  08044EE4  4170              STRB    R1, [R0,#(byte_20001FAD - 0x20001FAC)]  ; XREF OUT: 0x20001FAD:byte_20001FAD
  08044EE6  C807              LSLS    R0, R1, #0x1F
  08044EE8  3AD4              BMI     loc_8044F60  ; XREF OUT: 0x08044F60:loc_8044F60
  08044EEA  6148              LDR     R0, =word_20001F88  ; XREF OUT: 0x08045070:off_8045070, 0x20001F88:word_20001F88
  08044EEC  0288              LDRH    R2, [R0]  ; XREF OUT: 0x20001F88:word_20001F88
  08044EEE  0092              STR     R2, [SP,#8+var_8]
  08044EF0  9DF80120          LDRB.W  R2, [SP,#8+var_8+1]
  08044EF4  521C              ADDS    R2, R2, #1
  08044EF6  8DF80120          STRB.W  R2, [SP,#8+var_8+1]
  08044EFA  9DF80020          LDRB.W  R2, [SP,#8+var_8]
  08044EFE  521C              ADDS    R2, R2, #1
  08044F00  8DF80020          STRB.W  R2, [SP,#8+var_8]
  08044F04  00AA              ADD     R2, SP, #8+var_8
  08044F06  1388              LDRH    R3, [R2,#8+var_8]
  08044F08  0380              STRH    R3, [R0]  ; XREF OUT: 0x20001F88:word_20001F88
  08044F0A  4288              LDRH    R2, [R0,#(word_20001F8A - 0x20001F88)]  ; XREF OUT: 0x20001F8A:word_20001F8A
  08044F0C  0092              STR     R2, [SP,#8+var_8]
  08044F0E  9DF80120          LDRB.W  R2, [SP,#8+var_8+1]
  08044F12  521C              ADDS    R2, R2, #1
  08044F14  8DF80120          STRB.W  R2, [SP,#8+var_8+1]
  08044F18  9DF80020          LDRB.W  R2, [SP,#8+var_8]
  08044F1C  521C              ADDS    R2, R2, #1
  08044F1E  8DF80020          STRB.W  R2, [SP,#8+var_8]
  08044F22  00AA              ADD     R2, SP, #8+var_8
  08044F24  1388              LDRH    R3, [R2,#8+var_8]
  08044F26  20F8023F          STRH.W  R3, [R0,#(word_20001F8A - 0x20001F88)]!  ; XREF OUT: 0x20001F8A:word_20001F8A
  08044F2A  0320              MOVS    R0, #3
  08044F2C  0142              TST     R1, R0
  08044F2E  17D1              BNE     loc_8044F60  ; XREF OUT: 0x08044F60:loc_8044F60
  08044F30  5048              LDR     R0, =unk_20001EB4  ; XREF OUT: 0x08045074:off_8045074, 0x20001EB4:unk_20001EB4
  08044F32  0421              MOVS    R1, #4
loc_8044F34:
  ; XREF IN: 0x08044F5E(Code_Near_Jump)
  08044F34  0278              LDRB    R2, [R0]
  08044F36  521C              ADDS    R2, R2, #1
  08044F38  00F8012B          STRB.W  R2, [R0],#1
  08044F3C  0278              LDRB    R2, [R0]
  08044F3E  521C              ADDS    R2, R2, #1
  08044F40  00F8012B          STRB.W  R2, [R0],#1
  08044F44  0278              LDRB    R2, [R0]
  08044F46  521C              ADDS    R2, R2, #1
  08044F48  00F8012B          STRB.W  R2, [R0],#1
  08044F4C  0278              LDRB    R2, [R0]
  08044F4E  521C              ADDS    R2, R2, #1
  08044F50  00F8012B          STRB.W  R2, [R0],#1
  08044F54  0278              LDRB    R2, [R0]
  08044F56  521C              ADDS    R2, R2, #1
  08044F58  00F8012B          STRB.W  R2, [R0],#1
  08044F5C  491E              SUBS    R1, R1, #1
  08044F5E  E9D1              BNE     loc_8044F34  ; XREF OUT: 0x08044F34:loc_8044F34
loc_8044F60:
  ; XREF IN: 0x08044EE8(Code_Near_Jump), 0x08044F2E(Code_Near_Jump)
  08044F60  11BC              POP     {R0,R4}
  08044F62  7047              BX      LR
