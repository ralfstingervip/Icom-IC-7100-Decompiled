; ============================================================================
; Function: sub_80316FC
; Address:  0x080316FC - 0x08031730 (size=52 bytes, chunks=1)
; Callers (2):
;   <- 0x080315F0 (sub_80315E4) [Code_Near_Call]
;   <- 0x08065314 (sub_8065312) [Code_Near_Call]
; ============================================================================

sub_80316FC:
  ; XREF IN: 0x080315F0(Code_Near_Call), 0x08065314(Code_Near_Call)
  080316FC  30B4              PUSH    {R4,R5}
  080316FE  DFF8AC03          LDR.W   R0, =byte_20001E09  ; XREF OUT: 0x08031AAC:off_8031AAC, 0x20001E09:byte_20001E09
  08031702  DFF8AC13          LDR.W   R1, =unk_20001E29  ; XREF OUT: 0x08031AB0:off_8031AB0, 0x20001E29:unk_20001E29
  08031706  0222              MOVS    R2, #2
loc_8031708:
  ; XREF IN: 0x0803172A(Code_Near_Jump)
  08031708  0378              LDRB    R3, [R0]
  0803170A  CC7D              LDRB    R4, [R1,#0x17]
  0803170C  1D1B              SUBS    R5, R3, R4
  0803170E  EDB2              UXTB    R5, R5
  08031710  45B1              CBZ     R5, loc_8031724  ; XREF OUT: 0x08031724:loc_8031724
  08031712  A342              CMP     R3, R4
  08031714  AFBF              ITEEE GE
  08031716  5B1E              SUBGE   R3, R3, #1
  08031718  6D42              NEGLT   R5, R5
  0803171A  EDB2              UXTBLT  R5, R5
  0803171C  5B1C              ADDLT   R3, R3, #1
  0803171E  022D              CMP     R5, #2
  08031720  28BF              IT CS
  08031722  CB75              STRBCS  R3, [R1,#0x17]
loc_8031724:
  ; XREF IN: 0x08031710(Code_Near_Jump)
  08031724  491C              ADDS    R1, R1, #1
  08031726  401C              ADDS    R0, R0, #1
  08031728  521E              SUBS    R2, R2, #1
  0803172A  EDD1              BNE     loc_8031708  ; XREF OUT: 0x08031708:loc_8031708
  0803172C  30BC              POP     {R4,R5}
  0803172E  7047              BX      LR
