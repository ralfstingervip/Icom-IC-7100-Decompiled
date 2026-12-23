; ============================================================================
; Function: sub_8043710
; Address:  0x08043710 - 0x08043760 (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C5B8 (sub_803C1F4) [Code_Near_Call]
; Callees (2):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x08044CF4 (sub_8044CA8) [Code_Near_Jump]
; ============================================================================

sub_8043710:
  ; XREF IN: 0x0803C5B8(Code_Near_Call)
  08043710  2DE9F043          PUSH.W  {R4-R9,LR}
  08043714  83B0              SUB     SP, SP, #0xC
  08043716  9046              MOV     R8, R2
  08043718  1D46              MOV     R5, R3
  0804371A  0A9E              LDR     R6, [SP,#0x28+arg_0]
  0804371C  DFF8307C          LDR.W   R7, =byte_20001F78  ; XREF OUT: 0x08044350:off_8044350, 0x20001F78:byte_20001F78
  08043720  0878              LDRB    R0, [R1]
  08043722  401D              ADDS    R0, R0, #5
  08043724  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043726  4878              LDRB    R0, [R1,#1]
  08043728  0930              ADDS    R0, #9
  0804372A  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804372C  9C20              MOVS    R0, #0x9C
  0804372E  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043730  0C20              MOVS    R0, #0xC
  08043732  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08043734  1920              MOVS    R0, #0x19
  08043736  DFF88015          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x08043CB8:off_8043CB8, 0x20001044:unk_20001044
  0804373A  00FB0819          MLA.W   R9, R0, R8, R1
  0804373E  DFF8D04D          LDR.W   R4, =byte_20001F04  ; XREF OUT: 0x08044510:off_8044510, 0x20001F04:byte_20001F04
  08043742  1421              MOVS    R1, #0x14
  08043744  09F13300          ADD.W   R0, R9, #0x33 ; '3'
  08043748  ECF7EEFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0804374C  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804374E  09F23300          ADDW    R0, R9, #0x33 ; '3'
  08043752  6060              STR     R0, [R4,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043754  0020              MOVS    R0, #0
  08043756  6072              STRB    R0, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043758  0720              MOVS    R0, #7
  0804375A  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804375C  01F0CABA          B.W     loc_8044CF4  ; XREF OUT: 0x08044CF4:loc_8044CF4
