; ============================================================================
; Function: sub_8001A9C
; Address:  0x08001A9C - 0x08001AEE (size=82 bytes, chunks=1)
; Callers (4):
;   <- 0x080011FA (sub_8001174) [Code_Near_Call]
;   <- 0x08001566 (sub_800151A) [Code_Near_Call]
;   <- 0x08031B06 (sub_8031B00) [Code_Near_Call]
;   <- 0x080653F0 (sub_806533C) [Code_Near_Call]
; Callees (2):
;   -> 0x08001E5C (sub_8001E5C) [Code_Near_Call]
;   -> 0x08001E5C (sub_8001E5C) [Code_Near_Jump]
; ============================================================================

sub_8001A9C:
  ; XREF IN: 0x080011FA(Code_Near_Call), 0x08001566(Code_Near_Call), 0x08031B06(Code_Near_Call), 0x080653F0(Code_Near_Call)
  08001A9C  11B5              PUSH    {R0,R4,LR}
  08001A9E  81B0              SUB     SP, SP, #4
  08001AA0  134C              LDR     R4, =GPIOE_CRL  ; XREF OUT: 0x08001AF0:off_8001AF0, 0x40011800:GPIOE_CRL
  08001AA2  9DF80400          LDRB.W  R0, [SP,#0x10+var_C]
  08001AA6  C209              LSRS    R2, R0, #7
  08001AA8  4FF40061          MOV.W   R1, #0x800
  08001AAC  2046              MOV     R0, R4
  08001AAE  00F0D5F9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08001AB2  9DF80400          LDRB.W  R0, [SP,#0x10+var_C]
  08001AB6  C0F38012          UBFX.W  R2, R0, #6, #1
  08001ABA  4FF48051          MOV.W   R1, #0x1000
  08001ABE  2046              MOV     R0, R4
  08001AC0  00F0CCF9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08001AC4  9DF80400          LDRB.W  R0, [SP,#0x10+var_C]
  08001AC8  C0F34012          UBFX.W  R2, R0, #5, #1
  08001ACC  4FF40051          MOV.W   R1, #0x2000
  08001AD0  2046              MOV     R0, R4
  08001AD2  00F0C3F9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08001AD6  9DF80400          LDRB.W  R0, [SP,#0x10+var_C]
  08001ADA  C0F30012          UBFX.W  R2, R0, #4, #1
  08001ADE  4FF48041          MOV.W   R1, #0x4000
  08001AE2  2046              MOV     R0, R4
  08001AE4  02B0              ADD     SP, SP, #8
  08001AE6  BDE81040          POP.W   {R4,LR}
  08001AEA  00F0B7B9          B.W     sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
