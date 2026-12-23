; ============================================================================
; Function: sub_80048B4
; Address:  0x080048B4 - 0x080048F2 (size=62 bytes, chunks=1)
; Callers (4):
;   <- 0x08004BCE (sub_8004BA0) [Code_Near_Call]
;   <- 0x08004DB2 (sub_8004D84) [Code_Near_Call]
;   <- 0x080050E4 (sub_80050A6) [Code_Near_Call]
;   <- 0x0800555C (sub_8005540) [Code_Near_Call]
; Callees (1):
;   -> 0x08030650 (sub_8030650) [Code_Near_Call]
; ============================================================================

sub_80048B4:
  ; XREF IN: 0x08004BCE(Code_Near_Call), 0x08004DB2(Code_Near_Call), 0x080050E4(Code_Near_Call), 0x0800555C(Code_Near_Call)
  080048B4  2DE9F041          PUSH.W  {R4-R8,LR}
  080048B8  8046              MOV     R8, R0
  080048BA  0D46              MOV     R5, R1
  080048BC  1646              MOV     R6, R2
  080048BE  0027              MOVS    R7, #0
  080048C0  0024              MOVS    R4, #0
  080048C2  4A2E              CMP     R6, #0x4A ; 'J'
  080048C4  12D2              BCS     loc_80048EC  ; XREF OUT: 0x080048EC:loc_80048EC
  080048C6  8EB1              CBZ     R6, loc_80048EC  ; XREF OUT: 0x080048EC:loc_80048EC
loc_80048C8:
  ; XREF IN: 0x080048EA(Code_Near_Jump)
  080048C8  18F8010B          LDRB.W  R0, [R8],#1
  080048CC  2870              STRB    R0, [R5]
  080048CE  7F1C              ADDS    R7, R7, #1
  080048D0  2846              MOV     R0, R5
  080048D2  2BF0BDFE          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  080048D6  20B1              CBZ     R0, loc_80048E2  ; XREF OUT: 0x080048E2:loc_80048E2
  080048D8  1020              MOVS    R0, #0x10
  080048DA  2870              STRB    R0, [R5]
  080048DC  08F10108          ADD.W   R8, R8, #1
  080048E0  7F1C              ADDS    R7, R7, #1
loc_80048E2:
  ; XREF IN: 0x080048D6(Code_Near_Jump)
  080048E2  6D1C              ADDS    R5, R5, #1
  080048E4  641C              ADDS    R4, R4, #1
  080048E6  FFB2              UXTB    R7, R7
  080048E8  B742              CMP     R7, R6
  080048EA  EDD3              BCC     loc_80048C8  ; XREF OUT: 0x080048C8:loc_80048C8
loc_80048EC:
  ; XREF IN: 0x080048C4(Code_Near_Jump), 0x080048C6(Code_Near_Jump)
  080048EC  E0B2              UXTB    R0, R4
  080048EE  BDE8F081          POP.W   {R4-R8,PC}
