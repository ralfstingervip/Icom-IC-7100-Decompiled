; ============================================================================
; Function: sub_80438FA
; Address:  0x080438FA - 0x08043974 (size=122 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C5D8 (sub_803C1F4) [Code_Near_Call]
; Callees (3):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Jump]
; ============================================================================

sub_80438FA:
  ; XREF IN: 0x0803C5D8(Code_Near_Call)
  080438FA  2DE9F041          PUSH.W  {R4-R8,LR}
  080438FE  0D46              MOV     R5, R1
  08043900  DFF80C4C          LDR.W   R4, =byte_20001F04  ; XREF OUT: 0x08044510:off_8044510, 0x20001F04:byte_20001F04
  08043904  0720              MOVS    R0, #7
  08043906  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043908  DFF8446A          LDR.W   R6, =byte_20001F78  ; XREF OUT: 0x08044350:off_8044350, 0x20001F78:byte_20001F78
  0804390C  2878              LDRB    R0, [R5]
  0804390E  C01C              ADDS    R0, R0, #3
  08043910  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043912  6878              LDRB    R0, [R5,#1]
  08043914  0930              ADDS    R0, #9
  08043916  7070              STRB    R0, [R6,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043918  1220              MOVS    R0, #0x12
  0804391A  B070              STRB    R0, [R6,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804391C  0C20              MOVS    R0, #0xC
  0804391E  F070              STRB    R0, [R6,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08043920  0020              MOVS    R0, #0
  08043922  6072              STRB    R0, [R4,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043924  4E20              MOVS    R0, #0x4E ; 'N'
  08043926  E449              LDR     R1, =unk_20001044  ; XREF OUT: 0x08043CB8:off_8043CB8, 0x20001044:unk_20001044
  08043928  00FB0218          MLA.W   R8, R0, R2, R1
  0804392C  08F21217          ADDW    R7, R8, #0x112
  08043930  0321              MOVS    R1, #3
  08043932  3846              MOV     R0, R7
  08043934  ECF7F8F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08043938  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804393A  6760              STR     R7, [R4,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804393C  0022              MOVS    R2, #0
  0804393E  2146              MOV     R1, R4
  08043940  3046              MOV     R0, R6
  08043942  F6F747FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08043946  2878              LDRB    R0, [R5]
  08043948  1530              ADDS    R0, #0x15
  0804394A  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804394C  6878              LDRB    R0, [R5,#1]
  0804394E  0930              ADDS    R0, #9
  08043950  7070              STRB    R0, [R6,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043952  8A20              MOVS    R0, #0x8A
  08043954  B070              STRB    R0, [R6,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043956  08F21515          ADDW    R5, R8, #0x115
  0804395A  1721              MOVS    R1, #0x17
  0804395C  2846              MOV     R0, R5
  0804395E  ECF7E3F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08043962  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043964  6560              STR     R5, [R4,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043966  0022              MOVS    R2, #0
  08043968  2146              MOV     R1, R4
  0804396A  3046              MOV     R0, R6
  0804396C  BDE8F041          POP.W   {R4-R8,LR}
  08043970  F6F730BE          B.W     sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
