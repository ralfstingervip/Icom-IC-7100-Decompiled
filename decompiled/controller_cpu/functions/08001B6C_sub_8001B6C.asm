; ============================================================================
; Function: sub_8001B6C
; Address:  0x08001B6C - 0x08001BDC (size=112 bytes, chunks=1)
; Callers (2):
;   <- 0x0800162A (sub_80015B8) [Code_Near_Call]
;   <- 0x08064392 (sub_8064390) [Code_Near_Call]
; Callees (2):
;   -> 0x08001E5C (sub_8001E5C) [Code_Near_Call]
;   -> 0x08001E5C (sub_8001E5C) [Code_Near_Jump]
; ============================================================================

sub_8001B6C:
  ; XREF IN: 0x0800162A(Code_Near_Call), 0x08064392(Code_Near_Call)
  08001B6C  10B5              PUSH    {R4,LR}
  08001B6E  2D4C              LDR     R4, =GPIOC_CRL  ; XREF OUT: 0x08001C24:off_8001C24, 0x40011000:GPIOC_CRL
  08001B70  0122              MOVS    R2, #1
  08001B72  0121              MOVS    R1, #1
  08001B74  2046              MOV     R0, R4
  08001B76  00F071F9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08001B7A  0122              MOVS    R2, #1
  08001B7C  0221              MOVS    R1, #2
  08001B7E  2046              MOV     R0, R4
  08001B80  00F06CF9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08001B84  0122              MOVS    R2, #1
  08001B86  0421              MOVS    R1, #4
  08001B88  2046              MOV     R0, R4
  08001B8A  00F067F9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08001B8E  0122              MOVS    R2, #1
  08001B90  0821              MOVS    R1, #8
  08001B92  2046              MOV     R0, R4
  08001B94  00F062F9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08001B98  0122              MOVS    R2, #1
  08001B9A  1021              MOVS    R1, #0x10
  08001B9C  2046              MOV     R0, R4
  08001B9E  00F05DF9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08001BA2  0122              MOVS    R2, #1
  08001BA4  2021              MOVS    R1, #0x20 ; ' '
  08001BA6  2046              MOV     R0, R4
  08001BA8  00F058F9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08001BAC  0122              MOVS    R2, #1
  08001BAE  4021              MOVS    R1, #0x40 ; '@'
  08001BB0  2046              MOV     R0, R4
  08001BB2  00F053F9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08001BB6  0122              MOVS    R2, #1
  08001BB8  8021              MOVS    R1, #0x80
  08001BBA  2046              MOV     R0, R4
  08001BBC  00F04EF9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08001BC0  0122              MOVS    R2, #1
  08001BC2  4FF48041          MOV.W   R1, #0x4000
  08001BC6  2046              MOV     R0, R4
  08001BC8  00F048F9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08001BCC  0122              MOVS    R2, #1
  08001BCE  4FF40041          MOV.W   R1, #0x8000
  08001BD2  2046              MOV     R0, R4
  08001BD4  BDE81040          POP.W   {R4,LR}
  08001BD8  00F040B9          B.W     sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
