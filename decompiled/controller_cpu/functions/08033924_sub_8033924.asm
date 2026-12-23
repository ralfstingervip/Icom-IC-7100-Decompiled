; ============================================================================
; Function: sub_8033924
; Address:  0x08033924 - 0x08033980 (size=92 bytes, chunks=1)
; Callers (8):
;   <- 0x080319A4 (sub_8031886) [Code_Near_Call]
;   <- 0x08031A2A (sub_8031886) [Code_Near_Call]
;   <- 0x080321D8 (sub_803217C) [Code_Near_Call]
;   <- 0x08032218 (sub_803217C) [Code_Near_Call]
;   <- 0x0803225C (sub_803217C) [Code_Near_Call]
;   <- 0x08032636 (sub_80325A0) [Code_Near_Call]
;   <- 0x080328F0 (sub_80328C4) [Code_Near_Call]
;   <- 0x08066B16 (sub_8066AB6) [Code_Near_Call]
; ============================================================================

sub_8033924:
  ; XREF IN: 0x080319A4(Code_Near_Call), 0x08031A2A(Code_Near_Call), 0x080321D8(Code_Near_Call), 0x08032218(Code_Near_Call), 0x0803225C(Code_Near_Call), 0x08032636(Code_Near_Call), 0x080328F0(Code_Near_Call), 0x08066B16(Code_Near_Call)
  08033924  70B4              PUSH    {R4-R6}
  08033926  0378              LDRB    R3, [R0]
  08033928  1A46              MOV     R2, R3
  0803392A  0121              MOVS    R1, #1
  0803392C  90F90340          LDRSB.W R4, [R0,#3]
  08033930  ECB1              CBZ     R4, loc_803396E  ; XREF OUT: 0x0803396E:loc_803396E
  08033932  134B              LDR     R3, =SCB_AIRCR  ; XREF OUT: 0x08033980:off_8033980, 0xE000ED0C:SCB_AIRCR
  08033934  1B68              LDR     R3, [R3]  ; XREF OUT: 0xE000ED0C:SCB_AIRCR
  08033936  03F4E063          AND.W   R3, R3, #0x700
  0803393A  C3F5E063          RSB.W   R3, R3, #0x700
  0803393E  1B0A              LSRS    R3, R3, #8
  08033940  4478              LDRB    R4, [R0,#1]
  08033942  C3F10405          RSB.W   R5, R3, #4
  08033946  AC40              LSLS    R4, R5
  08033948  8578              LDRB    R5, [R0,#2]
  0803394A  0F26              MOVS    R6, #0xF
  0803394C  26FA03F3          LSR.W   R3, R6, R3
  08033950  2B40              ANDS    R3, R5
  08033952  2343              ORRS    R3, R4
  08033954  1B01              LSLS    R3, R3, #4
  08033956  0B4C              LDR     R4, =NVIC_IPR0  ; XREF OUT: 0x08033984:off_8033984, 0xE000E400:NVIC_IPR0
  08033958  1355              STRB    R3, [R2,R4]
  0803395A  0078              LDRB    R0, [R0]
  0803395C  4211              ASRS    R2, R0, #5
  0803395E  0A4B              LDR     R3, =NVIC_ISER0  ; XREF OUT: 0x08033988:off_8033988, 0xE000E100:NVIC_ISER0
  08033960  00F01F00          AND.W   R0, R0, #0x1F
  08033964  01FA00F0          LSL.W   R0, R1, R0
  08033968  43F82200          STR.W   R0, [R3,R2,LSL#2]
  0803396C  06E0              B       loc_803397C  ; XREF OUT: 0x0803397C:loc_803397C
loc_803396E:
  ; XREF IN: 0x08033930(Code_Near_Jump)
  0803396E  5011              ASRS    R0, R2, #5
  08033970  064A              LDR     R2, =NVIC_ICER0  ; XREF OUT: 0x0803398C:off_803398C, 0xE000E180:NVIC_ICER0
  08033972  03F01F03          AND.W   R3, R3, #0x1F
  08033976  9940              LSLS    R1, R3
  08033978  42F82010          STR.W   R1, [R2,R0,LSL#2]
loc_803397C:
  ; XREF IN: 0x0803396C(Code_Near_Jump)
  0803397C  70BC              POP     {R4-R6}
  0803397E  7047              BX      LR
