; ============================================================================
; Function: sub_200000C8
; Address:  0x200000C8 - 0x20000168 (size=160 bytes, chunks=1)
; Callers (1):
;   <- 0x200001C2 (sub_20000168) [Code_Near_Call]
; ============================================================================

sub_200000C8:
  ; XREF IN: 0x200001C2(Code_Near_Call)
  200000C8  F8B5              PUSH    {R3-R7,LR}
  200000CA  1446              MOV     R4, R2
  200000CC  0022              MOVS    R2, #0
  200000CE  4B78              LDRB    R3, [R1,#1]
  200000D0  8D78              LDRB    R5, [R1,#2]
  200000D2  2D02              LSLS    R5, R5, #8
  200000D4  05EB0343          ADD.W   R3, R5, R3,LSL#16
  200000D8  CD78              LDRB    R5, [R1,#3]
  200000DA  EB18              ADDS    R3, R5, R3
  200000DC  03F10063          ADD.W   R3, R3, #0x8000000
  200000E0  0025              MOVS    R5, #0
  200000E2  1E46              MOV     R6, R3
  200000E4  091D              ADDS    R1, R1, #4
loc_200000E6:
  ; XREF IN: 0x20000150(Code_Near_Jump)
  200000E6  16F8017B          LDRB.W  R7, [R6],#1
  200000EA  11F801CB          LDRB.W  R12, [R1],#1
  200000EE  BC45              CMP     R12, R7
  200000F0  02D0              BEQ     loc_200000F8  ; XREF OUT: 0x200000F8:loc_200000F8
loc_200000F2:
  ; XREF IN: 0x2000011A(Code_Near_Jump), 0x20000132(Code_Near_Jump), 0x2000014A(Code_Near_Jump)
  200000F2  0121              MOVS    R1, #1
  200000F4  2170              STRB    R1, [R4]
  200000F6  2CE0              B       loc_20000152  ; XREF OUT: 0x20000152:loc_20000152
loc_200000F8:
  ; XREF IN: 0x200000F0(Code_Near_Jump)
  200000F8  16F8017B          LDRB.W  R7, [R6],#1
  200000FC  11F801CB          LDRB.W  R12, [R1],#1
  20000100  BC45              CMP     R12, R7
  20000102  02BF              ITTT EQ
  20000104  16F8017B          LDRBEQ.W R7, [R6],#1
  20000108  11F801CB          LDRBEQ.W R12, [R1],#1
  2000010C  BC45              CMPEQ   R12, R7
  2000010E  02BF              ITTT EQ
  20000110  16F8017B          LDRBEQ.W R7, [R6],#1
  20000114  11F801CB          LDRBEQ.W R12, [R1],#1
  20000118  BC45              CMPEQ   R12, R7
  2000011A  EAD1              BNE     loc_200000F2  ; XREF OUT: 0x200000F2:loc_200000F2
  2000011C  16F8017B          LDRB.W  R7, [R6],#1
  20000120  11F801CB          LDRB.W  R12, [R1],#1
  20000124  BC45              CMP     R12, R7
  20000126  02BF              ITTT EQ
  20000128  16F8017B          LDRBEQ.W R7, [R6],#1
  2000012C  11F801CB          LDRBEQ.W R12, [R1],#1
  20000130  BC45              CMPEQ   R12, R7
  20000132  DED1              BNE     loc_200000F2  ; XREF OUT: 0x200000F2:loc_200000F2
  20000134  16F8017B          LDRB.W  R7, [R6],#1
  20000138  11F801CB          LDRB.W  R12, [R1],#1
  2000013C  BC45              CMP     R12, R7
  2000013E  02BF              ITTT EQ
  20000140  16F8017B          LDRBEQ.W R7, [R6],#1
  20000144  11F801CB          LDRBEQ.W R12, [R1],#1
  20000148  BC45              CMPEQ   R12, R7
  2000014A  D2D1              BNE     loc_200000F2  ; XREF OUT: 0x200000F2:loc_200000F2
  2000014C  0835              ADDS    R5, #8
  2000014E  802D              CMP     R5, #0x80
  20000150  C9DB              BLT     loc_200000E6  ; XREF OUT: 0x200000E6:loc_200000E6
loc_20000152:
  ; XREF IN: 0x200000F6(Code_Near_Jump)
  20000152  5A49              LDR     R1, =unk_8002780  ; XREF OUT: 0x08002780:unk_8002780, 0x200002BC:off_200002BC
  20000154  8B42              CMP     R3, R1
  20000156  05D3              BCC     loc_20000164  ; XREF OUT: 0x20000164:loc_20000164
  20000158  2178              LDRB    R1, [R4]
  2000015A  11B1              CBZ     R1, loc_20000162  ; XREF OUT: 0x20000162:loc_20000162
  2000015C  D0F80008          LDR.W   R0, [R0,#0x800]
  20000160  8047              BLX     R0
loc_20000162:
  ; XREF IN: 0x2000015A(Code_Near_Jump)
  20000162  2278              LDRB    R2, [R4]
loc_20000164:
  ; XREF IN: 0x20000156(Code_Near_Jump)
  20000164  1046              MOV     R0, R2
  20000166  F2BD              POP     {R1,R4-R7,PC}
