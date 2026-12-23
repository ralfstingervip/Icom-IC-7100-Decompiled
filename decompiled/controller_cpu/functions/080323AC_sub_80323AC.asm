; ============================================================================
; Function: sub_80323AC
; Address:  0x080323AC - 0x08032440 (size=148 bytes, chunks=1)
; Callers (2):
;   <- 0x08030EC2 (sub_8030E6A) [Code_Near_Call]
;   <- 0x08066B5C (sub_8066AB6) [Code_Near_Call]
; ============================================================================

sub_80323AC:
  ; XREF IN: 0x08030EC2(Code_Near_Call), 0x08066B5C(Code_Near_Call)
  080323AC  4F48              LDR     R0, =word_20001F10  ; XREF OUT: 0x080324EC:off_80324EC, 0x20001F10:word_20001F10
  080323AE  8178              LDRB    R1, [R0,#(word_20001F12 - 0x20001F10)]  ; XREF OUT: 0x20001F12:word_20001F12
  080323B0  0529              CMP     R1, #5
  080323B2  00D2              BCS     loc_80323B6  ; XREF OUT: 0x080323B6:loc_80323B6
  080323B4  7047              BX      LR
loc_80323B6:
  ; XREF IN: 0x080323B2(Code_Near_Jump)
  080323B6  18B4              PUSH    {R3,R4}
  080323B8  0021              MOVS    R1, #0
  080323BA  8170              STRB    R1, [R0,#(word_20001F12 - 0x20001F10)]  ; XREF OUT: 0x20001F12:word_20001F12
  080323BC  4D48              LDR     R0, =byte_200017B4  ; XREF OUT: 0x080324F4:off_80324F4, 0x200017B4:byte_200017B4
  080323BE  C078              LDRB    R0, [R0,#(byte_200017B7 - 0x200017B4)]  ; XREF OUT: 0x200017B7:byte_200017B7
  080323C0  0006              LSLS    R0, R0, #0x18
  080323C2  4CBF              ITE MI
  080323C4  40F2EE22          MOVWMI  R2, #0x2EE
  080323C8  BC22              MOVPL   R2, #0xBC
  080323CA  4E48              LDR     R0, =byte_20001E24  ; XREF OUT: 0x08032504:off_8032504, 0x20001E24:byte_20001E24
  080323CC  C17D              LDRB    R1, [R0,#(byte_20001E3B - 0x20001E24)]  ; XREF OUT: 0x20001E3B:byte_20001E3B
  080323CE  8DF80110          STRB.W  R1, [SP,#8+var_8+1]
  080323D2  017E              LDRB    R1, [R0,#(byte_20001E3C - 0x20001E24)]  ; XREF OUT: 0x20001E3C:byte_20001E3C
  080323D4  8DF80010          STRB.W  R1, [SP,#8+var_8]
  080323D8  4349              LDR     R1, =byte_20001F1C  ; XREF OUT: 0x080324E8:off_80324E8, 0x20001F1C:byte_20001F1C
  080323DA  CB88              LDRH    R3, [R1,#(word_20001F22 - 0x20001F1C)]  ; XREF OUT: 0x20001F22:word_20001F22
  080323DC  BDF80040          LDRH.W  R4, [SP,#8+var_8]
  080323E0  CC80              STRH    R4, [R1,#(word_20001F22 - 0x20001F1C)]  ; XREF OUT: 0x20001F22:word_20001F22
  080323E2  BDF80040          LDRH.W  R4, [SP,#8+var_8]
  080323E6  E31A              SUBS    R3, R4, R3
  080323E8  1CB2              SXTH    R4, R3
  080323EA  002C              CMP     R4, #0
  080323EC  48BF              IT MI
  080323EE  5B42              NEGMI   R3, R3
  080323F0  0C89              LDRH    R4, [R1,#(word_20001F24 - 0x20001F1C)]  ; XREF OUT: 0x20001F24:word_20001F24
  080323F2  9BB2              UXTH    R3, R3
  080323F4  5A43              MULS    R2, R3
  080323F6  4FF6FF73          MOVW    R3, #0xFFFF
  080323FA  1B1B              SUBS    R3, R3, R4
  080323FC  5A43              MULS    R2, R3
  080323FE  04EB1242          ADD.W   R2, R4, R2,LSR#16
  08032402  4FF41673          MOV.W   R3, #0x258
  08032406  6343              MULS    R3, R4
  08032408  A2EB1342          SUB.W   R2, R2, R3,LSR#16
  0803240C  0A81              STRH    R2, [R1,#(word_20001F24 - 0x20001F1C)]  ; XREF OUT: 0x20001F24:word_20001F24
  0803240E  1204              LSLS    R2, R2, #0x10
  08032410  120E              LSRS    R2, R2, #0x18
  08032412  4B78              LDRB    R3, [R1,#(byte_20001F1D - 0x20001F1C)]  ; XREF OUT: 0x20001F1D:byte_20001F1D
  08032414  9B1A              SUBS    R3, R3, R2
  08032416  DBB2              UXTB    R3, R3
  08032418  5CB2              SXTB    R4, R3
  0803241A  002C              CMP     R4, #0
  0803241C  44BF              ITT MI
  0803241E  5B42              NEGMI   R3, R3
  08032420  DBB2              UXTBMI  R3, R3
  08032422  032B              CMP     R3, #3
  08032424  28BF              IT CS
  08032426  4A70              STRBCS  R2, [R1,#(byte_20001F1D - 0x20001F1C)]  ; XREF OUT: 0x20001F1D:byte_20001F1D
  08032428  0021              MOVS    R1, #0
  0803242A  374B              LDR     R3, =byte_20001FA8  ; XREF OUT: 0x08032508:off_8032508, 0x20001FA8:byte_20001FA8
  0803242C  1C78              LDRB    R4, [R3]  ; XREF OUT: 0x20001FA8:byte_20001FA8
  0803242E  A242              CMP     R2, R4
  08032430  A1BF              ITTTT GE
  08032432  0121              MOVGE   R1, #1
  08032434  5B78              LDRBGE  R3, [R3,#(byte_20001FA9 - 0x20001FA8)]  ; XREF OUT: 0x20001FA9:byte_20001FA9
  08032436  9A42              CMPGE   R2, R3
  08032438  0221              MOVGE   R1, #2
  0803243A  4176              STRB    R1, [R0,#(byte_20001E3D - 0x20001E24)]  ; XREF OUT: 0x20001E3D:byte_20001E3D
  0803243C  11BC              POP     {R0,R4}
  0803243E  7047              BX      LR
