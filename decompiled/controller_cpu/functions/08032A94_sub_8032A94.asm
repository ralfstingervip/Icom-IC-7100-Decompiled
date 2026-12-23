; ============================================================================
; Function: sub_8032A94
; Address:  0x08032A94 - 0x08032B38 (size=164 bytes, chunks=1)
; Callers (1):
;   <- 0x08032A4A (sub_8032960) [Code_Near_Call]
; Callees (3):
;   -> 0x08040B28 (sub_8040B28) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x08032B38 (sub_8032B38) [Code_Near_Call]
; ============================================================================

sub_8032A94:
  ; XREF IN: 0x08032A4A(Code_Near_Call)
  08032A94  2DE9F843          PUSH.W  {R3-R9,LR}
  08032A98  AA4C              LDR     R4, =byte_20001F26  ; XREF OUT: 0x08032D44:off_8032D44, 0x20001F26:byte_20001F26
  08032A9A  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F26:byte_20001F26
  08032A9C  B04D              LDR     R5, =byte_20001E24  ; XREF OUT: 0x08032D60:off_8032D60, 0x20001E24:byte_20001E24
  08032A9E  DFF8C492          LDR.W   R9, =unk_20001E44  ; XREF OUT: 0x08032D64:off_8032D64, 0x20001E44:unk_20001E44
  08032AA2  C0F12002          RSB.W   R2, R0, #0x20 ; ' '
  08032AA6  00EB0901          ADD.W   R1, R0, R9
  08032AAA  4019              ADDS    R0, R0, R5
  08032AAC  0EF03CF8          BL      sub_8040B28  ; XREF OUT: 0x08040B28:sub_8040B28
  08032AB0  2278              LDRB    R2, [R4]  ; XREF OUT: 0x20001F26:byte_20001F26
  08032AB2  1718              ADDS    R7, R2, R0
  08032AB4  FFB2              UXTB    R7, R7
  08032AB6  212F              CMP     R7, #0x21 ; '!'
  08032AB8  07D3              BCC     loc_8032ACA  ; XREF OUT: 0x08032ACA:loc_8032ACA
  08032ABA  4946              MOV     R1, R9
  08032ABC  2846              MOV     R0, R5
  08032ABE  0EF033F8          BL      sub_8040B28  ; XREF OUT: 0x08040B28:sub_8040B28
  08032AC2  C7B2              UXTB    R7, R0
  08032AC4  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F26:byte_20001F26
  08032AC6  B842              CMP     R0, R7
  08032AC8  34DB              BLT     locret_8032B34  ; XREF OUT: 0x08032B34:locret_8032B34
loc_8032ACA:
  ; XREF IN: 0x08032AB8(Code_Near_Jump)
  08032ACA  0FF2BC20          ADR.W   R0, unk_8032D88  ; XREF OUT: 0x08032D88:unk_8032D88
  08032ACE  3F5C              LDRB    R7, [R7,R0]
  08032AD0  0FF2D420          ADR.W   R0, unk_8032DA8  ; XREF OUT: 0x08032DA8:unk_8032DA8
  08032AD4  3E5C              LDRB    R6, [R7,R0]
  08032AD6  4FF00008          MOV.W   R8, #0
  08032ADA  CEB9              CBNZ    R6, loc_8032B10  ; XREF OUT: 0x08032B10:loc_8032B10
  08032ADC  3818              ADDS    R0, R7, R0
  08032ADE  002E              CMP     R6, #0
  08032AE0  04D1              BNE     loc_8032AEC  ; XREF OUT: 0x08032AEC:loc_8032AEC
loc_8032AE2:
  ; XREF IN: 0x08032AEA(Code_Near_Jump)
  08032AE2  761C              ADDS    R6, R6, #1
  08032AE4  10F8011F          LDRB.W  R1, [R0,#1]!
  08032AE8  0029              CMP     R1, #0
  08032AEA  FAD0              BEQ     loc_8032AE2  ; XREF OUT: 0x08032AE2:loc_8032AE2
loc_8032AEC:
  ; XREF IN: 0x08032AE0(Code_Near_Jump)
  08032AEC  F6B2              UXTB    R6, R6
  08032AEE  F019              ADDS    R0, R6, R7
  08032AF0  4119              ADDS    R1, R0, R5
  08032AF2  491E              SUBS    R1, R1, #1
  08032AF4  4844              ADD     R0, R9
  08032AF6  401E              SUBS    R0, R0, #1
  08032AF8  04E0              B       loc_8032B04  ; XREF OUT: 0x08032B04:loc_8032B04
loc_8032AFA:
  ; XREF IN: 0x08032B0E(Code_Near_Jump)
  08032AFA  F6B2              UXTB    R6, R6
  08032AFC  BEB1              CBZ     R6, loc_8032B2E  ; XREF OUT: 0x08032B2E:loc_8032B2E
  08032AFE  761E              SUBS    R6, R6, #1
  08032B00  08F10108          ADD.W   R8, R8, #1
loc_8032B04:
  ; XREF IN: 0x08032AF8(Code_Near_Jump)
  08032B04  11F80129          LDRB.W  R2, [R1],#-1
  08032B08  10F80139          LDRB.W  R3, [R0],#-1
  08032B0C  9A42              CMP     R2, R3
  08032B0E  F4D0              BEQ     loc_8032AFA  ; XREF OUT: 0x08032AFA:loc_8032AFA
loc_8032B10:
  ; XREF IN: 0x08032ADA(Code_Near_Jump)
  08032B10  F6B2              UXTB    R6, R6
  08032B12  66B1              CBZ     R6, loc_8032B2E  ; XREF OUT: 0x08032B2E:loc_8032B2E
  08032B14  72B6              CPSID   I
  08032B16  B944              ADD     R9, R7
  08032B18  3246              MOV     R2, R6
  08032B1A  7919              ADDS    R1, R7, R5
  08032B1C  4846              MOV     R0, R9
  08032B1E  FDF7B3FD          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08032B22  62B6              CPSIE   I
  08032B24  3246              MOV     R2, R6
  08032B26  4946              MOV     R1, R9
  08032B28  3846              MOV     R0, R7
  08032B2A  00F005F8          BL      sub_8032B38  ; XREF OUT: 0x08032B38:sub_8032B38
loc_8032B2E:
  ; XREF IN: 0x08032AFC(Code_Near_Jump), 0x08032B12(Code_Near_Jump)
  08032B2E  F019              ADDS    R0, R6, R7
  08032B30  4044              ADD     R0, R8
  08032B32  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F26:byte_20001F26
locret_8032B34:
  ; XREF IN: 0x08032AC8(Code_Near_Jump)
  08032B34  BDE8F183          POP.W   {R0,R4-R9,PC}
