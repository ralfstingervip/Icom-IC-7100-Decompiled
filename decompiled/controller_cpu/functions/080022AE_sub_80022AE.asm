; ============================================================================
; Function: sub_80022AE
; Address:  0x080022AE - 0x080022C0 (size=18 bytes, chunks=1)
; Callers (5):
;   <- 0x08001B0C (sub_8001AF4) [Code_Near_Call]
;   <- 0x080319FC (sub_8031886) [Code_Near_Call]
;   <- 0x0803222E (sub_803217C) [Code_Near_Call]
;   <- 0x080325AE (sub_80325A0) [Code_Near_Call]
;   <- 0x08066AE6 (sub_8066AB6) [Code_Near_Call]
; ============================================================================

sub_80022AE:
  ; XREF IN: 0x08001B0C(Code_Near_Call), 0x080319FC(Code_Near_Call), 0x0803222E(Code_Near_Call), 0x080325AE(Code_Near_Call), 0x08066AE6(Code_Near_Call)
  080022AE  4FF6FF71          MOVW    R1, #0xFFFF
  080022B2  8180              STRH    R1, [R0,#4]
  080022B4  0021              MOVS    R1, #0
  080022B6  0180              STRH    R1, [R0]
  080022B8  C180              STRH    R1, [R0,#6]
  080022BA  4180              STRH    R1, [R0,#2]
  080022BC  0172              STRB    R1, [R0,#8]
  080022BE  7047              BX      LR
