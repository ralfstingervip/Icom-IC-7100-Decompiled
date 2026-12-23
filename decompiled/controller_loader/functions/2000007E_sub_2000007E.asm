; ============================================================================
; Function: sub_2000007E
; Address:  0x2000007E - 0x200000C8 (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0x20000174 (sub_20000168) [Code_Near_Call]
; Callees (4):
;   -> 0x200002F4 (sub_200002F4) [Code_Near_Call]
;   -> 0x20000374 (sub_20000374) [Code_Near_Call]
;   -> 0x20000318 (sub_20000318) [Code_Near_Call]
;   -> 0x20000304 (sub_20000304) [Code_Near_Call]
; ============================================================================

sub_2000007E:
  ; XREF IN: 0x20000174(Code_Near_Call)
  2000007E  F8B5              PUSH    {R3-R7,LR}
  20000080  041D              ADDS    R4, R0, #4
  20000082  4178              LDRB    R1, [R0,#1]
  20000084  8278              LDRB    R2, [R0,#2]
  20000086  1202              LSLS    R2, R2, #8
  20000088  02EB0141          ADD.W   R1, R2, R1,LSL#16
  2000008C  C078              LDRB    R0, [R0,#3]
  2000008E  4018              ADDS    R0, R0, R1
  20000090  00F10065          ADD.W   R5, R0, #0x8000000
  20000094  B0F5805F          CMP.W   R0, #0x1000
  20000098  38BF              IT CC
  2000009A  0426              MOVCC   R6, #4
  2000009C  12D3              BCC     loc_200000C4  ; XREF OUT: 0x200000C4:loc_200000C4
  2000009E  00F029F9          BL      sub_200002F4  ; XREF OUT: 0x200002F4:sub_200002F4
  200000A2  3420              MOVS    R0, #0x34 ; '4'
  200000A4  00F066F9          BL      sub_20000374  ; XREF OUT: 0x20000374:sub_20000374
  200000A8  4027              MOVS    R7, #0x40 ; '@'
loc_200000AA:
  ; XREF IN: 0x200000BE(Code_Near_Jump)
  200000AA  34F8021B          LDRH.W  R1, [R4],#2
  200000AE  2846              MOV     R0, R5
  200000B0  00F032F9          BL      sub_20000318  ; XREF OUT: 0x20000318:sub_20000318
  200000B4  0646              MOV     R6, R0
  200000B6  042E              CMP     R6, #4
  200000B8  02D1              BNE     loc_200000C0  ; XREF OUT: 0x200000C0:loc_200000C0
  200000BA  AD1C              ADDS    R5, R5, #2
  200000BC  7F1E              SUBS    R7, R7, #1
  200000BE  F4D1              BNE     loc_200000AA  ; XREF OUT: 0x200000AA:loc_200000AA
loc_200000C0:
  ; XREF IN: 0x200000B8(Code_Near_Jump)
  200000C0  00F020F9          BL      sub_20000304  ; XREF OUT: 0x20000304:sub_20000304
loc_200000C4:
  ; XREF IN: 0x2000009C(Code_Near_Jump)
  200000C4  3046              MOV     R0, R6
  200000C6  F2BD              POP     {R1,R4-R7,PC}
