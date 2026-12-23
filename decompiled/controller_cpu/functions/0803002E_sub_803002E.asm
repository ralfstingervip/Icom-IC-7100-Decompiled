; ============================================================================
; Function: sub_803002E
; Address:  0x0803002E - 0x08030046 (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0x0802FCBC (sub_802FC9C) [Code_Near_Call]
; ============================================================================

sub_803002E:
  ; XREF IN: 0x0802FCBC(Code_Near_Call)
  0803002E  49B1              CBZ     R1, locret_8030044  ; XREF OUT: 0x08030044:locret_8030044
loc_8030030:
  ; XREF IN: 0x08030042(Code_Near_Jump)
  08030030  0278              LDRB    R2, [R0]
  08030032  302A              CMP     R2, #0x30 ; '0'
  08030034  04BF              ITT EQ
  08030036  0F22              MOVEQ   R2, #0xF
  08030038  0270              STRBEQ  R2, [R0]
  0803003A  401C              ADDS    R0, R0, #1
  0803003C  491E              SUBS    R1, R1, #1
  0803003E  C9B2              UXTB    R1, R1
  08030040  0029              CMP     R1, #0
  08030042  F5D1              BNE     loc_8030030  ; XREF OUT: 0x08030030:loc_8030030
locret_8030044:
  ; XREF IN: 0x0803002E(Code_Near_Jump)
  08030044  7047              BX      LR
