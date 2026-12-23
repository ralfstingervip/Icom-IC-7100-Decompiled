; ============================================================================
; Function: sub_80652EE
; Address:  0x080652EE - 0x08065312 (size=36 bytes, chunks=1)
; Callers (10):
;   <- 0x08064CF2 (sub_8064C28) [Code_Near_Call]
;   <- 0x08064D18 (sub_8064C28) [Code_Near_Call]
;   <- 0x08064D78 (sub_8064C28) [Code_Near_Call]
;   <- 0x08064EEE (sub_8064E9C) [Code_Near_Call]
;   <- 0x08065026 (sub_8064F6A) [Code_Near_Call]
;   <- 0x0806509C (sub_8064F6A) [Code_Near_Call]
;   <- 0x08065100 (sub_8064F6A) [Code_Near_Call]
;   <- 0x0806516A (sub_8064F6A) [Code_Near_Call]
;   <- 0x080651C6 (sub_8064F6A) [Code_Near_Call]
;   <- 0x0806522A (sub_8064F6A) [Code_Near_Call]
; ============================================================================

sub_80652EE:
  ; XREF IN: 0x08064CF2(Code_Near_Call), 0x08064D18(Code_Near_Call), 0x08064D78(Code_Near_Call), 0x08064EEE(Code_Near_Call), 0x08065026(Code_Near_Call), 0x0806509C(Code_Near_Call), 0x08065100(Code_Near_Call), 0x0806516A(Code_Near_Call), ... (+2)
  080652EE  30B4              PUSH    {R4,R5}
  080652F0  4348              LDR     R0, =byte_20001F64  ; XREF OUT: 0x08065400:off_8065400, 0x20001F64:byte_20001F64
  080652F2  4749              LDR     R1, =byte_20001E24  ; XREF OUT: 0x08065410:off_8065410, 0x20001E24:byte_20001E24
  080652F4  434A              LDR     R2, =byte_20001F5C  ; XREF OUT: 0x08065404:off_8065404, 0x20001F5C:byte_20001F5C
  080652F6  0523              MOVS    R3, #5
loc_80652F8:
  ; XREF IN: 0x0806530C(Code_Near_Jump)
  080652F8  8C7B              LDRB    R4, [R1,#0xE]
  080652FA  1578              LDRB    R5, [R2]
  080652FC  6540              EORS    R5, R4
  080652FE  2540              ANDS    R5, R4
  08065300  00F8015B          STRB.W  R5, [R0],#1
  08065304  02F8014B          STRB.W  R4, [R2],#1
  08065308  491C              ADDS    R1, R1, #1
  0806530A  5B1E              SUBS    R3, R3, #1
  0806530C  F4D1              BNE     loc_80652F8  ; XREF OUT: 0x080652F8:loc_80652F8
  0806530E  30BC              POP     {R4,R5}
  08065310  7047              BX      LR
