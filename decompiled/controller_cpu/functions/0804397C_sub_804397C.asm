; ============================================================================
; Function: sub_804397C
; Address:  0x0804397C - 0x08043A00 (size=132 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C5E4 (sub_803C1F4) [Code_Near_Call]
; Callees (3):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A76A (sub_803A76A) [Code_Near_Jump]
; ============================================================================

sub_804397C:
  ; XREF IN: 0x0803C5E4(Code_Near_Call)
  0804397C  2DE9F041          PUSH.W  {R4-R8,LR}
  08043980  0D46              MOV     R5, R1
  08043982  DFF8CC49          LDR.W   R4, =byte_20001F78  ; XREF OUT: 0x08044350:off_8044350, 0x20001F78:byte_20001F78
  08043986  2878              LDRB    R0, [R5]
  08043988  401D              ADDS    R0, R0, #5
  0804398A  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804398C  6878              LDRB    R0, [R5,#1]
  0804398E  801C              ADDS    R0, R0, #2
  08043990  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043992  1820              MOVS    R0, #0x18
  08043994  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043996  DFF8786B          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08044510:off_8044510, 0x20001F04:byte_20001F04
  0804399A  0720              MOVS    R0, #7
  0804399C  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804399E  0020              MOVS    R0, #0
  080439A0  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080439A2  4E20              MOVS    R0, #0x4E ; 'N'
  080439A4  C449              LDR     R1, =unk_20001044  ; XREF OUT: 0x08043CB8:off_8043CB8, 0x20001044:unk_20001044
  080439A6  00FB0218          MLA.W   R8, R0, R2, R1
  080439AA  08F21217          ADDW    R7, R8, #0x112
  080439AE  0421              MOVS    R1, #4
  080439B0  3846              MOV     R0, R7
  080439B2  ECF7B9F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080439B6  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080439B8  7760              STR     R7, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080439BA  0022              MOVS    R2, #0
  080439BC  3146              MOV     R1, R6
  080439BE  2046              MOV     R0, R4
  080439C0  F6F708FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080439C4  2878              LDRB    R0, [R5]
  080439C6  1F30              ADDS    R0, #0x1F
  080439C8  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  080439CA  6878              LDRB    R0, [R5,#1]
  080439CC  801C              ADDS    R0, R0, #2
  080439CE  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080439D0  8420              MOVS    R0, #0x84
  080439D2  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080439D4  0C20              MOVS    R0, #0xC
  080439D6  E070              STRB    R0, [R4,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080439D8  0320              MOVS    R0, #3
  080439DA  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080439DC  0020              MOVS    R0, #0
  080439DE  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080439E0  08F21615          ADDW    R5, R8, #0x116
  080439E4  4621              MOVS    R1, #0x46 ; 'F'
  080439E6  2846              MOV     R0, R5
  080439E8  ECF79EF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080439EC  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080439EE  7560              STR     R5, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080439F0  0123              MOVS    R3, #1
  080439F2  0222              MOVS    R2, #2
  080439F4  3146              MOV     R1, R6
  080439F6  2046              MOV     R0, R4
  080439F8  BDE8F041          POP.W   {R4-R8,LR}
  080439FC  F6F7B5BE          B.W     sub_803A76A  ; XREF OUT: 0x0803A76A:sub_803A76A
