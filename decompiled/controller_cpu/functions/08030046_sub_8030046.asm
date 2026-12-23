; ============================================================================
; Function: sub_8030046
; Address:  0x08030046 - 0x0803005E (size=24 bytes, chunks=1)
; Callers (32):
;   <- 0x0802F196 (sub_802F180) [Code_Near_Call]
;   <- 0x0802F1BC (sub_802F180) [Code_Near_Call]
;   <- 0x0802F1E2 (sub_802F180) [Code_Near_Call]
;   <- 0x0802F208 (sub_802F180) [Code_Near_Call]
;   <- 0x0802F22E (sub_802F180) [Code_Near_Call]
;   <- 0x0802F254 (sub_802F180) [Code_Near_Call]
;   <- 0x0803B2B6 (sub_803B280) [Code_Near_Call]
;   <- 0x0803B2C0 (sub_803B280) [Code_Near_Call]
;   <- 0x0803B330 (sub_803B280) [Code_Near_Call]
;   <- 0x0803B33A (sub_803B280) [Code_Near_Call]
;   <- 0x0803D8EC (sub_803D6B8) [Code_Near_Call]
;   <- 0x0803DA1E (sub_803D6B8) [Code_Near_Call]
;   <- 0x0803DE6C (sub_803DDD0) [Code_Near_Call]
;   <- 0x0803E050 (sub_803DFB6) [Code_Near_Call]
;   <- 0x08040340 (sub_80402C2) [Code_Near_Call]
;   <- 0x0805881A (sub_80587A8) [Code_Near_Call]
;   <- 0x0805885A (sub_80587A8) [Code_Near_Call]
;   <- 0x080588C2 (sub_80587A8) [Code_Near_Call]
;   <- 0x080588FE (sub_80587A8) [Code_Near_Call]
;   <- 0x0805893E (sub_80587A8) [Code_Near_Call]
;   <- 0x08058ADA (sub_80587A8) [Code_Near_Call]
;   <- 0x08058B18 (sub_80587A8) [Code_Near_Call]
;   <- 0x08058D38 (sub_8058B68) [Code_Near_Call]
;   <- 0x08058D86 (sub_8058B68) [Code_Near_Call]
;   <- 0x08059068 (sub_8058FD8) [Code_Near_Call]
;   <- 0x080590AC (sub_8058FD8) [Code_Near_Call]
;   <- 0x08065BD4 (sub_8065B5C) [Code_Near_Call]
;   <- 0x08065C12 (sub_8065B5C) [Code_Near_Call]
;   <- 0x08065C7A (sub_8065B5C) [Code_Near_Call]
;   <- 0x08065CB6 (sub_8065B5C) [Code_Near_Call]
;   <- 0x08065CF6 (sub_8065B5C) [Code_Near_Call]
;   <- 0x08065EE6 (sub_8065E5C) [Code_Near_Call]
; ============================================================================

sub_8030046:
  ; XREF IN: 0x0802F196(Code_Near_Call), 0x0802F1BC(Code_Near_Call), 0x0802F1E2(Code_Near_Call), 0x0802F208(Code_Near_Call), 0x0802F22E(Code_Near_Call), 0x0802F254(Code_Near_Call), 0x0803B2B6(Code_Near_Call), 0x0803B2C0(Code_Near_Call), ... (+24)
  08030046  49B1              CBZ     R1, locret_803005C  ; XREF OUT: 0x0803005C:locret_803005C
loc_8030048:
  ; XREF IN: 0x0803005A(Code_Near_Jump)
  08030048  0278              LDRB    R2, [R0]
  0803004A  302A              CMP     R2, #0x30 ; '0'
  0803004C  04BF              ITT EQ
  0803004E  0F22              MOVEQ   R2, #0xF
  08030050  0270              STRBEQ  R2, [R0]
  08030052  401C              ADDS    R0, R0, #1
  08030054  491E              SUBS    R1, R1, #1
  08030056  C9B2              UXTB    R1, R1
  08030058  0029              CMP     R1, #0
  0803005A  F5D1              BNE     loc_8030048  ; XREF OUT: 0x08030048:loc_8030048
locret_803005C:
  ; XREF IN: 0x08030046(Code_Near_Jump)
  0803005C  7047              BX      LR
