; ============================================================================
; Function: sub_8043688
; Address:  0x08043688 - 0x0804370C (size=132 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C5A4 (sub_803C1F4) [Code_Near_Call]
; Callees (4):
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x08044D10 (sub_8044CA8) [Code_Near_Jump]
; ============================================================================

sub_8043688:
  ; XREF IN: 0x0803C5A4(Code_Near_Call)
  08043688  2DE9F043          PUSH.W  {R4-R9,LR}
  0804368C  83B0              SUB     SP, SP, #0xC
  0804368E  0F46              MOV     R7, R1
  08043690  9046              MOV     R8, R2
  08043692  1D46              MOV     R5, R3
  08043694  0A9E              LDR     R6, [SP,#0x28+arg_0]
  08043696  0023              MOVS    R3, #0
  08043698  DFF8B02C          LDR.W   R2, =unk_804D758  ; XREF OUT: 0x0804434C:off_804434C, 0x0804D758:unk_804D758
  0804369C  7878              LDRB    R0, [R7,#1]
  0804369E  411D              ADDS    R1, R0, #5
  080436A0  C9B2              UXTB    R1, R1
  080436A2  3878              LDRB    R0, [R7]
  080436A4  001D              ADDS    R0, R0, #4
  080436A6  C0B2              UXTB    R0, R0
  080436A8  F8F7E6FC          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  080436AC  DFF8A04C          LDR.W   R4, =byte_20001F78  ; XREF OUT: 0x08044350:off_8044350, 0x20001F78:byte_20001F78
  080436B0  3878              LDRB    R0, [R7]
  080436B2  1930              ADDS    R0, #0x19
  080436B4  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  080436B6  7878              LDRB    R0, [R7,#1]
  080436B8  0930              ADDS    R0, #9
  080436BA  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080436BC  8420              MOVS    R0, #0x84
  080436BE  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080436C0  0C20              MOVS    R0, #0xC
  080436C2  E070              STRB    R0, [R4,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080436C4  1920              MOVS    R0, #0x19
  080436C6  DFF8F015          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x08043CB8:off_8043CB8, 0x20001044:unk_20001044
  080436CA  00FB0819          MLA.W   R9, R0, R8, R1
  080436CE  DFF8407E          LDR.W   R7, =byte_20001F04  ; XREF OUT: 0x08044510:off_8044510, 0x20001F04:byte_20001F04
  080436D2  1421              MOVS    R1, #0x14
  080436D4  09F13300          ADD.W   R0, R9, #0x33 ; '3'
  080436D8  ECF726FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080436DC  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080436DE  09F23300          ADDW    R0, R9, #0x33 ; '3'
  080436E2  7860              STR     R0, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080436E4  0020              MOVS    R0, #0
  080436E6  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080436E8  0720              MOVS    R0, #7
  080436EA  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  080436EC  0196              STR     R6, [SP,#0x28+var_24]
  080436EE  0095              STR     R5, [SP,#0x28+var_28]
  080436F0  A378              LDRB    R3, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080436F2  3A46              MOV     R2, R7
  080436F4  4146              MOV     R1, R8
  080436F6  0020              MOVS    R0, #0
  080436F8  FAF7FCFE          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  080436FC  3078              LDRB    R0, [R6]
  080436FE  0090              STR     R0, [SP,#0x28+var_28]
  08043700  2B78              LDRB    R3, [R5]
  08043702  0022              MOVS    R2, #0
  08043704  3946              MOV     R1, R7
  08043706  2046              MOV     R0, R4
  08043708  01F002BB          B.W     loc_8044D10  ; XREF OUT: 0x08044D10:loc_8044D10
