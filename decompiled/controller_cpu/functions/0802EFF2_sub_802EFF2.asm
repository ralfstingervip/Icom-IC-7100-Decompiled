; ============================================================================
; Function: sub_802EFF2
; Address:  0x0802EFF2 - 0x0802F002 (size=16 bytes, chunks=1)
; Callers (6):
;   <- 0x0805C4F0 (sub_805C4E0) [Code_Near_Call]
;   <- 0x0805E292 (sub_805E284) [Code_Near_Call]
;   <- 0x0805E348 (sub_805E33A) [Code_Near_Call]
;   <- 0x0805E3C6 (sub_805E33A) [Code_Near_Call]
;   <- 0x0805E4C8 (sub_805E4BA) [Code_Near_Call]
;   <- 0x08065F5C (sub_8065F4E) [Code_Near_Call]
; ============================================================================

sub_802EFF2:
  ; XREF IN: 0x0805C4F0(Code_Near_Call), 0x0805E292(Code_Near_Call), 0x0805E348(Code_Near_Call), 0x0805E3C6(Code_Near_Call), 0x0805E4C8(Code_Near_Call), 0x08065F5C(Code_Near_Call)
  0802EFF2  8242              CMP     R2, R0
  0802EFF4  38BF              IT CC
  0802EFF6  0246              MOVCC   R2, R0
  0802EFF8  9142              CMP     R1, R2
  0802EFFA  88BF              IT HI
  0802EFFC  1146              MOVHI   R1, R2
  0802EFFE  C8B2              UXTB    R0, R1
  0802F000  7047              BX      LR
