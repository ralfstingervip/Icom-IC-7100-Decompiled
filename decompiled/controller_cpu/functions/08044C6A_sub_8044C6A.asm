; ============================================================================
; Function: sub_8044C6A
; Address:  0x08044C6A - 0x08044CA4 (size=58 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C6AC (sub_803C1F4) [Code_Near_Call]
; Callees (2):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x08044CD6 (sub_8044CA8) [Code_Near_Jump]
; ============================================================================

sub_8044C6A:
  ; XREF IN: 0x0803C6AC(Code_Near_Call)
  08044C6A  2DE9F043          PUSH.W  {R4-R9,LR}
  08044C6E  83B0              SUB     SP, SP, #0xC
  08044C70  9846              MOV     R8, R3
  08044C72  0B9D              LDR     R5, [SP,#0x28+arg_4]
  08044C74  0C9E              LDR     R6, [SP,#0x28+arg_8]
  08044C76  604F              LDR     R7, =byte_20001F78  ; XREF OUT: 0x08044DF8:off_8044DF8, 0x20001F78:byte_20001F78
  08044C78  1078              LDRB    R0, [R2]
  08044C7A  401D              ADDS    R0, R0, #5
  08044C7C  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044C7E  5078              LDRB    R0, [R2,#1]
  08044C80  0930              ADDS    R0, #9
  08044C82  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08044C84  9C20              MOVS    R0, #0x9C
  08044C86  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044C88  0C20              MOVS    R0, #0xC
  08044C8A  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08044C8C  5B4C              LDR     R4, =byte_20001F04  ; XREF OUT: 0x08044DFC:off_8044DFC, 0x20001F04:byte_20001F04
  08044C8E  02AA              ADD     R2, SP, #0x28+var_20
  08044C90  0021              MOVS    R1, #0
  08044C92  2046              MOV     R0, R4
  08044C94  FBF707FC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08044C98  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044C9A  0728              CMP     R0, #7
  08044C9C  04BF              ITT EQ
  08044C9E  0620              MOVEQ   R0, #6
  08044CA0  2070              STRBEQ  R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044CA2  18E0              B       loc_8044CD6  ; XREF OUT: 0x08044CD6:loc_8044CD6
