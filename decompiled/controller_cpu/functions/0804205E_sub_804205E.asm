; ============================================================================
; Function: sub_804205E
; Address:  0x0804205E - 0x080420DE (size=128 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C460 (sub_803C1F4) [Code_Near_Call]
; Callees (3):
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803A76A (sub_803A76A) [Code_Near_Jump]
; ============================================================================

sub_804205E:
  ; XREF IN: 0x0803C460(Code_Near_Call)
  0804205E  F8B5              PUSH    {R3-R7,LR}
  08042060  0C46              MOV     R4, R1
  08042062  DFF8E458          LDR.W   R5, =byte_20001F78  ; XREF OUT: 0x08042948:off_8042948, 0x20001F78:byte_20001F78
  08042066  2078              LDRB    R0, [R4]
  08042068  401D              ADDS    R0, R0, #5
  0804206A  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804206C  6078              LDRB    R0, [R4,#1]
  0804206E  801C              ADDS    R0, R0, #2
  08042070  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042072  0C20              MOVS    R0, #0xC
  08042074  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042076  DFF8CC68          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08042944:off_8042944, 0x20001F04:byte_20001F04
  0804207A  0720              MOVS    R0, #7
  0804207C  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804207E  0020              MOVS    R0, #0
  08042080  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042082  0220              MOVS    R0, #2
  08042084  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042086  4E20              MOVS    R0, #0x4E ; 'N'
  08042088  DFF83815          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x080425C4:off_80425C4, 0x20001044:unk_20001044
  0804208C  00FB0217          MLA.W   R7, R0, R2, R1
  08042090  07F21210          ADDW    R0, R7, #0x112
  08042094  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042096  0022              MOVS    R2, #0
  08042098  3146              MOV     R1, R6
  0804209A  2846              MOV     R0, R5
  0804209C  F8F79AFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080420A0  0022              MOVS    R2, #0
  080420A2  3146              MOV     R1, R6
  080420A4  0020              MOVS    R0, #0
  080420A6  FEF7FEF9          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080420AA  2078              LDRB    R0, [R4]
  080420AC  1330              ADDS    R0, #0x13
  080420AE  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  080420B0  6078              LDRB    R0, [R4,#1]
  080420B2  801C              ADDS    R0, R0, #2
  080420B4  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080420B6  8F20              MOVS    R0, #0x8F
  080420B8  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080420BA  0C20              MOVS    R0, #0xC
  080420BC  E870              STRB    R0, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080420BE  0020              MOVS    R0, #0
  080420C0  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080420C2  1420              MOVS    R0, #0x14
  080420C4  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080420C6  07F21410          ADDW    R0, R7, #0x114
  080420CA  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080420CC  0123              MOVS    R3, #1
  080420CE  0222              MOVS    R2, #2
  080420D0  3146              MOV     R1, R6
  080420D2  2846              MOV     R0, R5
  080420D4  01B0              ADD     SP, SP, #4
  080420D6  BDE8F040          POP.W   {R4-R7,LR}
  080420DA  F8F746BB          B.W     sub_803A76A  ; XREF OUT: 0x0803A76A:sub_803A76A
