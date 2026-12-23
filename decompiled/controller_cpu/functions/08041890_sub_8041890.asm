; ============================================================================
; Function: sub_8041890
; Address:  0x08041890 - 0x0804192E (size=158 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C3D4 (sub_803C1F4) [Code_Near_Call]
; Callees (4):
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x08041E66 (sub_8041DFC) [Code_Near_Jump]
; ============================================================================

sub_8041890:
  ; XREF IN: 0x0803C3D4(Code_Near_Call)
  08041890  2DE9FC47          PUSH.W  {R2-R10,LR}
  08041894  0C46              MOV     R4, R1
  08041896  9046              MOV     R8, R2
  08041898  9946              MOV     R9, R3
  0804189A  0A9F              LDR     R7, [SP,#0x28+arg_0]
  0804189C  DFF8AC53          LDR.W   R5, =byte_20001F78  ; XREF OUT: 0x08041C4C:off_8041C4C, 0x20001F78:byte_20001F78
  080418A0  2078              LDRB    R0, [R4]
  080418A2  401D              ADDS    R0, R0, #5
  080418A4  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  080418A6  6078              LDRB    R0, [R4,#1]
  080418A8  0930              ADDS    R0, #9
  080418AA  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080418AC  1220              MOVS    R0, #0x12
  080418AE  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080418B0  E74E              LDR     R6, =byte_20001F04  ; XREF OUT: 0x08041C50:off_8041C50, 0x20001F04:byte_20001F04
  080418B2  0720              MOVS    R0, #7
  080418B4  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080418B6  0020              MOVS    R0, #0
  080418B8  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080418BA  0320              MOVS    R0, #3
  080418BC  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080418BE  4E20              MOVS    R0, #0x4E ; 'N'
  080418C0  DFF8CC19          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x08042290:off_8042290, 0x20001044:unk_20001044
  080418C4  00FB081A          MLA.W   R10, R0, R8, R1
  080418C8  0AF21210          ADDW    R0, R10, #0x112
  080418CC  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080418CE  0022              MOVS    R2, #0
  080418D0  3146              MOV     R1, R6
  080418D2  2846              MOV     R0, R5
  080418D4  F8F77EFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080418D8  9AF82501          LDRB.W  R0, [R10,#0x125]
  080418DC  98B1              CBZ     R0, loc_8041906  ; XREF OUT: 0x08041906:loc_8041906
  080418DE  2078              LDRB    R0, [R4]
  080418E0  7438              SUBS    R0, #0x74 ; 't'
  080418E2  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  080418E4  6078              LDRB    R0, [R4,#1]
  080418E6  0A30              ADDS    R0, #0xA
  080418E8  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080418EA  0020              MOVS    R0, #0
  080418EC  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080418EE  E870              STRB    R0, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080418F0  DFF8FC14          LDR.W   R1, =dword_20001F7C  ; XREF OUT: 0x08041DF0:off_8041DF0, 0x20001F7C:dword_20001F7C
  080418F4  DFF8C80C          LDR.W   R0, =unk_804CD24  ; XREF OUT: 0x080425C0:off_80425C0, 0x0804CD24:unk_804CD24
  080418F8  0860              STR     R0, [R1]  ; XREF OUT: 0x20001F7C:dword_20001F7C
  080418FA  0022              MOVS    R2, #0
  080418FC  2846              MOV     R0, R5
  080418FE  F8F724FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  08041902  6C20              MOVS    R0, #0x6C ; 'l'
  08041904  00E0              B       loc_8041908  ; XREF OUT: 0x08041908:loc_8041908
loc_8041906:
  ; XREF IN: 0x080418DC(Code_Near_Jump)
  08041906  8420              MOVS    R0, #0x84
loc_8041908:
  ; XREF IN: 0x08041904(Code_Near_Jump)
  08041908  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804190A  0022              MOVS    R2, #0
  0804190C  3146              MOV     R1, R6
  0804190E  0020              MOVS    R0, #0
  08041910  FEF7C9FD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08041914  2078              LDRB    R0, [R4]
  08041916  1930              ADDS    R0, #0x19
  08041918  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804191A  6078              LDRB    R0, [R4,#1]
  0804191C  0930              ADDS    R0, #9
  0804191E  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041920  0020              MOVS    R0, #0
  08041922  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041924  1020              MOVS    R0, #0x10
  08041926  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041928  0AF21510          ADDW    R0, R10, #0x115
  0804192C  9BE2              B       loc_8041E66  ; XREF OUT: 0x08041E66:loc_8041E66
