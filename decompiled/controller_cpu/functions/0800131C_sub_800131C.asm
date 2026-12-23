; ============================================================================
; Function: sub_800131C
; Address:  0x0800131C - 0x08001348 (size=44 bytes, chunks=1)
; Callers (2):
;   <- 0x0800141C (sub_8001348) [Code_Near_Call]
;   <- 0x08001426 (sub_8001348) [Code_Near_Call]
; ============================================================================

sub_800131C:
  ; XREF IN: 0x0800141C(Code_Near_Call), 0x08001426(Code_Near_Call)
  0800131C  0022              MOVS    R2, #0
  0800131E  59B1              CBZ     R1, loc_8001338  ; XREF OUT: 0x08001338:loc_8001338
loc_8001320:
  ; XREF IN: 0x08001336(Code_Near_Jump)
  08001320  1201              LSLS    R2, R2, #4
  08001322  10F8013B          LDRB.W  R3, [R0],#1
  08001326  A3F1300C          SUB.W   R12, R3, #0x30 ; '0'
  0800132A  BCF10A0F          CMP.W   R12, #0xA
  0800132E  05D2              BCS     loc_800133C  ; XREF OUT: 0x0800133C:loc_800133C
  08001330  303B              SUBS    R3, #0x30 ; '0'
  08001332  9A18              ADDS    R2, R3, R2
loc_8001334:
  ; XREF IN: 0x08001342(Code_Near_Jump)
  08001334  491E              SUBS    R1, R1, #1
  08001336  F3D1              BNE     loc_8001320  ; XREF OUT: 0x08001320:loc_8001320
loc_8001338:
  ; XREF IN: 0x0800131E(Code_Near_Jump), 0x08001346(Code_Near_Jump)
  08001338  1046              MOV     R0, R2
  0800133A  7047              BX      LR
loc_800133C:
  ; XREF IN: 0x0800132E(Code_Near_Jump)
  0800133C  2D2B              CMP     R3, #0x2D ; '-'
  0800133E  18BF              IT NE
  08001340  2E2B              CMPNE   R3, #0x2E ; '.'
  08001342  F7D0              BEQ     loc_8001334  ; XREF OUT: 0x08001334:loc_8001334
  08001344  0022              MOVS    R2, #0
  08001346  F7E7              B       loc_8001338  ; XREF OUT: 0x08001338:loc_8001338
