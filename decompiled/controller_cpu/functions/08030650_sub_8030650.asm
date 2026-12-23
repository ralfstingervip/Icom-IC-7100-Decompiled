; ============================================================================
; Function: sub_8030650
; Address:  0x08030650 - 0x08030664 (size=20 bytes, chunks=1)
; Callers (14):
;   <- 0x080048D2 (sub_80048B4) [Code_Near_Call]
;   <- 0x08004C18 (sub_8004BA0) [Code_Near_Call]
;   <- 0x08004E02 (sub_8004D84) [Code_Near_Call]
;   <- 0x0800512A (sub_80050A6) [Code_Near_Call]
;   <- 0x08005180 (sub_80050A6) [Code_Near_Call]
;   <- 0x0802FD46 (sub_802FD28) [Code_Near_Call]
;   <- 0x0802FE02 (sub_802FD98) [Code_Near_Call]
;   <- 0x0802FE1A (sub_802FD98) [Code_Near_Call]
;   <- 0x08036CD8 (sub_8036142) [Code_Near_Call]
;   <- 0x08036DBC (sub_8036142) [Code_Near_Call]
;   <- 0x08036E32 (sub_8036142) [Code_Near_Call]
;   <- 0x08036EB0 (sub_8036142) [Code_Near_Call]
;   <- 0x0803A320 (sub_803A2E0) [Code_Near_Call]
;   <- 0x0803A388 (sub_803A2E0) [Code_Near_Call]
; ============================================================================

sub_8030650:
  ; XREF IN: 0x080048D2(Code_Near_Call), 0x08004C18(Code_Near_Call), 0x08004E02(Code_Near_Call), 0x0800512A(Code_Near_Call), 0x08005180(Code_Near_Call), 0x0802FD46(Code_Near_Call), 0x0802FE02(Code_Near_Call), 0x0802FE1A(Code_Near_Call), ... (+6)
  08030650  0178              LDRB    R1, [R0]
  08030652  0020              MOVS    R0, #0
  08030654  A1F18102          SUB.W   R2, R1, #0x81
  08030658  1F2A              CMP     R2, #0x1F
  0803065A  26BF              ITTE CS
  0803065C  E039              SUBCS   R1, #0xE0
  0803065E  1029              CMPCS   R1, #0x10
  08030660  0120              MOVCC   R0, #1
  08030662  7047              BX      LR
