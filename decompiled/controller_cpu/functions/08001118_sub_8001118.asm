; ============================================================================
; Function: sub_8001118
; Address:  0x08001118 - 0x08001136 (size=30 bytes, chunks=1)
; Callers (4):
;   <- 0x08001292 (sub_8001174) [Code_Near_Call]
;   <- 0x080012C0 (sub_80012A6) [Code_Near_Call]
;   <- 0x080012DE (sub_80012A6) [Code_Near_Call]
;   <- 0x080012FC (sub_80012A6) [Code_Near_Call]
; ============================================================================

sub_8001118:
  ; XREF IN: 0x08001292(Code_Near_Call), 0x080012C0(Code_Near_Call), 0x080012DE(Code_Near_Call), 0x080012FC(Code_Near_Call)
  08001118  30B4              PUSH    {R4,R5}
  0800111A  0023              MOVS    R3, #0
  0800111C  00E0              B       loc_8001120  ; XREF OUT: 0x08001120:loc_8001120
loc_800111E:
  ; XREF IN: 0x0800112C(Code_Near_Jump)
  0800111E  521E              SUBS    R2, R2, #1
loc_8001120:
  ; XREF IN: 0x0800111C(Code_Near_Jump)
  08001120  32B1              CBZ     R2, loc_8001130  ; XREF OUT: 0x08001130:loc_8001130
  08001122  10F8014B          LDRB.W  R4, [R0],#1
  08001126  11F8015B          LDRB.W  R5, [R1],#1
  0800112A  AC42              CMP     R4, R5
  0800112C  F7D0              BEQ     loc_800111E  ; XREF OUT: 0x0800111E:loc_800111E
  0800112E  0123              MOVS    R3, #1
loc_8001130:
  ; XREF IN: 0x08001120(Code_Near_Jump)
  08001130  1846              MOV     R0, R3
  08001132  30BC              POP     {R4,R5}
  08001134  7047              BX      LR
