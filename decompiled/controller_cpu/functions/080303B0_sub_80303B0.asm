; ============================================================================
; Function: sub_80303B0
; Address:  0x080303B0 - 0x08030470 (size=192 bytes, chunks=1)
; Callers (1):
;   <- 0x0803038E (sub_8030348) [Code_Near_Call]
; Callees (1):
;   -> 0x08030124 (sub_8030124) [Code_Near_Jump]
; ============================================================================

sub_80303B0:
  ; XREF IN: 0x0803038E(Code_Near_Call)
  080303B0  F8B5              PUSH    {R3-R7,LR}
  080303B2  9378              LDRB    R3, [R2,#2]
  080303B4  C3F15A03          RSB.W   R3, R3, #0x5A ; 'Z'
  080303B8  2E24              MOVS    R4, #0x2E ; '.'
  080303BA  6343              MULS    R3, R4
  080303BC  5A24              MOVS    R4, #0x5A ; 'Z'
  080303BE  B3FBF4F4          UDIV.W  R4, R3, R4
  080303C2  E4B2              UXTB    R4, R4
  080303C4  1379              LDRB    R3, [R2,#4]
  080303C6  D578              LDRB    R5, [R2,#3]
  080303C8  05EB0327          ADD.W   R7, R5, R3,LSL#8
  080303CC  BFB2              UXTH    R7, R7
  080303CE  BC46              MOV     R12, R7
  080303D0  4FF0010E          MOV.W   LR, #1
  080303D4  40F26913          MOVW    R3, #0x169
  080303D8  6546              MOV     R5, R12
  080303DA  9D42              CMP     R5, R3
  080303DC  28BF              IT CS
  080303DE  4FF0000C          MOVCS.W R12, #0
  080303E2  0CD2              BCS     loc_80303FE  ; XREF OUT: 0x080303FE:loc_80303FE
  080303E4  B52D              CMP     R5, #0xB5
  080303E6  05D3              BCC     loc_80303F4  ; XREF OUT: 0x080303F4:loc_80303F4
  080303E8  4FF0FF3E          MOV.W   LR, #0xFFFFFFFF
  080303EC  ACF1B405          SUB.W   R5, R12, #0xB4
  080303F0  1FFA85FC          UXTH.W  R12, R5
loc_80303F4:
  ; XREF IN: 0x080303E6(Code_Near_Jump)
  080303F4  6546              MOV     R5, R12
  080303F6  5B2D              CMP     R5, #0x5B ; '['
  080303F8  28BF              IT CS
  080303FA  CCF1B40C          RSBCS.W R12, R12, #0xB4
loc_80303FE:
  ; XREF IN: 0x080303E2(Code_Near_Jump)
  080303FE  42F21075          MOVW    R5, #0x2710
  08030402  0FF26C06          ADR.W   R6, unk_8030470  ; XREF OUT: 0x08030470:unk_8030470
  08030406  1FFA8CFC          UXTH.W  R12, R12
  0803040A  36F91CC0          LDRSH.W R12, [R6,R12,LSL#1]
  0803040E  0EFB0CFC          MUL.W   R12, LR, R12
  08030412  0FFA8CFC          SXTH.W  R12, R12
  08030416  0CFB04FC          MUL.W   R12, R12, R4
  0803041A  9CFBF5FC          SDIV.W  R12, R12, R5
  0803041E  6044              ADD     R0, R12
  08030420  4FF0010C          MOV.W   R12, #1
  08030424  9F42              CMP     R7, R3
  08030426  28BF              IT CS
  08030428  0027              MOVCS   R7, #0
  0803042A  5A37              ADDS    R7, #0x5A ; 'Z'
  0803042C  BFB2              UXTH    R7, R7
  0803042E  9F42              CMP     R7, R3
  08030430  24BF              ITT CS
  08030432  A7F5B477          SUBCS.W R7, R7, #0x168
  08030436  BFB2              UXTHCS  R7, R7
  08030438  B52F              CMP     R7, #0xB5
  0803043A  03D3              BCC     loc_8030444  ; XREF OUT: 0x08030444:loc_8030444
  0803043C  4FF0FF3C          MOV.W   R12, #0xFFFFFFFF
  08030440  B43F              SUBS    R7, #0xB4
  08030442  BFB2              UXTH    R7, R7
loc_8030444:
  ; XREF IN: 0x0803043A(Code_Near_Jump)
  08030444  5B2F              CMP     R7, #0x5B ; '['
  08030446  28BF              IT CS
  08030448  C7F1B407          RSBCS.W R7, R7, #0xB4
  0803044C  1378              LDRB    R3, [R2]
  0803044E  5278              LDRB    R2, [R2,#1]
  08030450  BFB2              UXTH    R7, R7
  08030452  36F91760          LDRSH.W R6, [R6,R7,LSL#1]
  08030456  0CFB06F6          MUL.W   R6, R12, R6
  0803045A  36B2              SXTH    R6, R6
  0803045C  7443              MULS    R4, R6
  0803045E  94FBF5F4          SDIV.W  R4, R4, R5
  08030462  091B              SUBS    R1, R1, R4
  08030464  C9B2              UXTB    R1, R1
  08030466  C0B2              UXTB    R0, R0
  08030468  01B0              ADD     SP, SP, #4
  0803046A  BDE8F040          POP.W   {R4-R7,LR}
  0803046E  59E6              B       sub_8030124  ; XREF OUT: 0x08030124:sub_8030124
