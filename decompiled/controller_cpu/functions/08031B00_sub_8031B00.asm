; ============================================================================
; Function: sub_8031B00
; Address:  0x08031B00 - 0x08031BA6 (size=166 bytes, chunks=1)
; Callers (2):
;   <- 0x08030EBE (sub_8030E6A) [Code_Near_Call]
;   <- 0x08066B58 (sub_8066AB6) [Code_Near_Call]
; Callees (3):
;   -> 0x08001A9C (sub_8001A9C) [Code_Near_Call]
;   -> 0x08001E5C (sub_8001E5C) [Code_Near_Call]
;   -> 0x08032278 (sub_8032278) [Code_Near_Jump]
; ============================================================================

sub_8031B00:
  ; XREF IN: 0x08030EBE(Code_Near_Call), 0x08066B58(Code_Near_Call)
  08031B00  38B5              PUSH    {R3-R5,LR}
  08031B02  DD4C              LDR     R4, =byte_200017B4  ; XREF OUT: 0x08031E78:off_8031E78, 0x200017B4:byte_200017B4
  08031B04  6078              LDRB    R0, [R4,#(byte_200017B5 - 0x200017B4)]  ; XREF OUT: 0x200017B5:byte_200017B5
  08031B06  CFF7C9FF          BL      sub_8001A9C  ; XREF OUT: 0x08001A9C:sub_8001A9C
  08031B0A  DC4D              LDR     R5, =GPIOE_CRL  ; XREF OUT: 0x08031E7C:off_8031E7C, 0x40011800:GPIOE_CRL
  08031B0C  A078              LDRB    R0, [R4,#(byte_200017B6 - 0x200017B4)]  ; XREF OUT: 0x200017B6:byte_200017B6
  08031B0E  C209              LSRS    R2, R0, #7
  08031B10  0121              MOVS    R1, #1
  08031B12  2846              MOV     R0, R5
  08031B14  D0F7A2F9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08031B18  A078              LDRB    R0, [R4,#(byte_200017B6 - 0x200017B4)]  ; XREF OUT: 0x200017B6:byte_200017B6
  08031B1A  C0F38012          UBFX.W  R2, R0, #6, #1
  08031B1E  0221              MOVS    R1, #2
  08031B20  2846              MOV     R0, R5
  08031B22  D0F79BF9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08031B26  A078              LDRB    R0, [R4,#(byte_200017B6 - 0x200017B4)]  ; XREF OUT: 0x200017B6:byte_200017B6
  08031B28  C0F34012          UBFX.W  R2, R0, #5, #1
  08031B2C  8021              MOVS    R1, #0x80
  08031B2E  2846              MOV     R0, R5
  08031B30  D0F794F9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08031B34  A078              LDRB    R0, [R4,#(byte_200017B6 - 0x200017B4)]  ; XREF OUT: 0x200017B6:byte_200017B6
  08031B36  C0F30012          UBFX.W  R2, R0, #4, #1
  08031B3A  4FF48071          MOV.W   R1, #0x100
  08031B3E  2846              MOV     R0, R5
  08031B40  D0F78CF9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08031B44  A078              LDRB    R0, [R4,#(byte_200017B6 - 0x200017B4)]  ; XREF OUT: 0x200017B6:byte_200017B6
  08031B46  C0F3C002          UBFX.W  R2, R0, #3, #1
  08031B4A  4FF40071          MOV.W   R1, #0x200
  08031B4E  2846              MOV     R0, R5
  08031B50  D0F784F9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08031B54  A078              LDRB    R0, [R4,#(byte_200017B6 - 0x200017B4)]  ; XREF OUT: 0x200017B6:byte_200017B6
  08031B56  C0F38002          UBFX.W  R2, R0, #2, #1
  08031B5A  4FF48061          MOV.W   R1, #0x400
  08031B5E  2846              MOV     R0, R5
  08031B60  D0F77CF9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08031B64  A078              LDRB    R0, [R4,#(byte_200017B6 - 0x200017B4)]  ; XREF OUT: 0x200017B6:byte_200017B6
  08031B66  C0F34002          UBFX.W  R2, R0, #1, #1
  08031B6A  4FF40041          MOV.W   R1, #0x8000
  08031B6E  2846              MOV     R0, R5
  08031B70  D0F774F9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08031B74  94F8B603          LDRB.W  R0, [R4,#(byte_20001B6A - 0x200017B4)]  ; XREF OUT: 0x20001B6A:byte_20001B6A
  08031B78  0328              CMP     R0, #3
  08031B7A  38BF              IT CC
  08031B7C  0320              MOVCC   R0, #3
  08031B7E  02D3              BCC     loc_8031B86  ; XREF OUT: 0x08031B86:loc_8031B86
  08031B80  FD28              CMP     R0, #0xFD
  08031B82  28BF              IT CS
  08031B84  FC20              MOVCS   R0, #0xFC
loc_8031B86:
  ; XREF IN: 0x08031B7E(Code_Near_Jump)
  08031B86  BE49              LDR     R1, =byte_20001FA8  ; XREF OUT: 0x08031E80:off_8031E80, 0x20001FA8:byte_20001FA8
  08031B88  0870              STRB    R0, [R1]  ; XREF OUT: 0x20001FA8:byte_20001FA8
  08031B8A  94F8B703          LDRB.W  R0, [R4,#(byte_20001B6B - 0x200017B4)]  ; XREF OUT: 0x20001B6B:byte_20001B6B
  08031B8E  0328              CMP     R0, #3
  08031B90  38BF              IT CC
  08031B92  0320              MOVCC   R0, #3
  08031B94  02D3              BCC     loc_8031B9C  ; XREF OUT: 0x08031B9C:loc_8031B9C
  08031B96  FD28              CMP     R0, #0xFD
  08031B98  28BF              IT CS
  08031B9A  FC20              MOVCS   R0, #0xFC
loc_8031B9C:
  ; XREF IN: 0x08031B94(Code_Near_Jump)
  08031B9C  4870              STRB    R0, [R1,#(byte_20001FA9 - 0x20001FA8)]  ; XREF OUT: 0x20001FA9:byte_20001FA9
  08031B9E  BDE83140          POP.W   {R0,R4,R5,LR}
  08031BA2  00F069BB          B.W     sub_8032278  ; XREF OUT: 0x08032278:sub_8032278
