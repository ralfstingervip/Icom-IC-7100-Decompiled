; ============================================================================
; Function: sub_80314EE
; Address:  0x080314EE - 0x0803155A (size=108 bytes, chunks=1)
; Callers (4):
;   <- 0x08030E8A (sub_8030E6A) [Code_Near_Call]
;   <- 0x080653E4 (sub_806533C) [Code_Near_Call]
;   <- 0x08066AD8 (sub_8066AB6) [Code_Near_Call]
;   <- 0x08066BFA (sub_8066B96) [Code_Near_Call]
; Callees (1):
;   -> 0x08030754 (sub_8030754) [Code_Near_Call]
; ============================================================================

sub_80314EE:
  ; XREF IN: 0x08030E8A(Code_Near_Call), 0x080653E4(Code_Near_Call), 0x08066AD8(Code_Near_Call), 0x08066BFA(Code_Near_Call)
  080314EE  1CB5              PUSH    {R2-R4,LR}
  080314F0  0121              MOVS    R1, #1
  080314F2  0191              STR     R1, [SP,#0x10+var_C]
  080314F4  0091              STR     R1, [SP,#0x10+var_10]
  080314F6  0323              MOVS    R3, #3
  080314F8  0FF28002          ADR.W   R2, unk_803157C  ; XREF OUT: 0x0803157C:unk_803157C
  080314FC  0FF27401          ADR.W   R1, unk_8031574  ; XREF OUT: 0x08031574:unk_8031574
  08031500  FFF728F9          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  08031504  1649              LDR     R1, =byte_20001FAE  ; XREF OUT: 0x08031560:off_8031560, 0x20001FAE:byte_20001FAE
  08031506  0A78              LDRB    R2, [R1]  ; XREF OUT: 0x20001FAE:byte_20001FAE
  08031508  C0B2              UXTB    R0, R0
  0803150A  9042              CMP     R0, R2
  0803150C  24D0              BEQ     locret_8031558  ; XREF OUT: 0x08031558:locret_8031558
  0803150E  2F28              CMP     R0, #0x2F ; '/'
  08031510  2CBF              ITE CS
  08031512  00F11202          ADDCS.W R2, R0, #0x12
  08031516  0246              MOVCC   R2, R0
  08031518  154B              LDR     R3, =dword_4001140C  ; XREF OUT: 0x08031570:off_8031570, 0x4001140C:dword_4001140C
  0803151A  0824              MOVS    R4, #8
  0803151C  5C60              STR     R4, [R3,#(dword_40011410 - 0x4001140C)]  ; XREF OUT: 0x40011410:dword_40011410
  0803151E  1024              MOVS    R4, #0x10
  08031520  9C60              STR     R4, [R3,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  08031522  4024              MOVS    R4, #0x40 ; '@'
  08031524  9C60              STR     R4, [R3,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  08031526  1C68              LDR     R4, [R3]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031528  ADF80040          STRH.W  R4, [SP,#0x10+var_10]
  0803152C  8124              MOVS    R4, #0x81
  0803152E  8DF80140          STRB.W  R4, [SP,#0x10+var_10+1]
  08031532  BDF80040          LDRH.W  R4, [SP,#0x10+var_10]
  08031536  1C60              STR     R4, [R3]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031538  4024              MOVS    R4, #0x40 ; '@'
  0803153A  5C60              STR     R4, [R3,#(dword_40011410 - 0x4001140C)]  ; XREF OUT: 0x40011410:dword_40011410
  0803153C  9C60              STR     R4, [R3,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  0803153E  1C68              LDR     R4, [R3]  ; XREF OUT: 0x4001140C:dword_4001140C
  08031540  ADF80040          STRH.W  R4, [SP,#0x10+var_10]
  08031544  8DF80120          STRB.W  R2, [SP,#0x10+var_10+1]
  08031548  BDF80020          LDRH.W  R2, [SP,#0x10+var_10]
  0803154C  1A60              STR     R2, [R3]  ; XREF OUT: 0x4001140C:dword_4001140C
  0803154E  4022              MOVS    R2, #0x40 ; '@'
  08031550  5A60              STR     R2, [R3,#(dword_40011410 - 0x4001140C)]  ; XREF OUT: 0x40011410:dword_40011410
  08031552  0822              MOVS    R2, #8
  08031554  9A60              STR     R2, [R3,#(dword_40011414 - 0x4001140C)]  ; XREF OUT: 0x40011414:dword_40011414
  08031556  0870              STRB    R0, [R1]  ; XREF OUT: 0x20001FAE:byte_20001FAE
locret_8031558:
  ; XREF IN: 0x0803150C(Code_Near_Jump)
  08031558  13BD              POP     {R0,R1,R4,PC}
