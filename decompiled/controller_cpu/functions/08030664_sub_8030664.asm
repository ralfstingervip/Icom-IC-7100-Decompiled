; ============================================================================
; Function: sub_8030664
; Address:  0x08030664 - 0x08030686 (size=34 bytes, chunks=1)
; Callers (7):
;   <- 0x08004CCC (sub_8004BA0) [Code_Near_Call]
;   <- 0x08004EBA (sub_8004D84) [Code_Near_Call]
;   <- 0x080052C0 (sub_80050A6) [Code_Near_Call]
;   <- 0x08005308 (sub_80050A6) [Code_Near_Call]
;   <- 0x0802FEDE (sub_802FD98) [Code_Near_Call]
;   <- 0x08030546 (sub_8030528) [Code_Near_Call]
;   <- 0x080305B0 (sub_8030588) [Code_Near_Call]
; ============================================================================

sub_8030664:
  ; XREF IN: 0x08004CCC(Code_Near_Call), 0x08004EBA(Code_Near_Call), 0x080052C0(Code_Near_Call), 0x08005308(Code_Near_Call), 0x0802FEDE(Code_Near_Call), 0x08030546(Code_Near_Call), 0x080305B0(Code_Near_Call)
  08030664  0178              LDRB    R1, [R0]
  08030666  0020              MOVS    R0, #0
  08030668  A1F18102          SUB.W   R2, R1, #0x81
  0803066C  1F2A              CMP     R2, #0x1F
  0803066E  24BF              ITT CS
  08030670  A1F1E002          SUBCS.W R2, R1, #0xE0
  08030674  102A              CMPCS   R2, #0x10
  08030676  01D2              BCS     loc_803067C  ; XREF OUT: 0x0803067C:loc_803067C
  08030678  0120              MOVS    R0, #1
  0803067A  7047              BX      LR
loc_803067C:
  ; XREF IN: 0x08030676(Code_Near_Jump)
  0803067C  A139              SUBS    R1, #0xA1
  0803067E  3F29              CMP     R1, #0x3F ; '?'
  08030680  38BF              IT CC
  08030682  0220              MOVCC   R0, #2
  08030684  7047              BX      LR
