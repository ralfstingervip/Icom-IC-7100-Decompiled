; ============================================================================
; Function: sub_80022D4
; Address:  0x080022D4 - 0x080022E4 (size=16 bytes, chunks=1)
; Callers (5):
;   <- 0x08031A34 (sub_8031886) [Code_Near_Call]
;   <- 0x08032266 (sub_803217C) [Code_Near_Call]
;   <- 0x080326BE (sub_8032692) [Code_Near_Call]
;   <- 0x080326D0 (sub_80326C6) [Code_Near_Call]
;   <- 0x08066B22 (sub_8066AB6) [Code_Near_Call]
; ============================================================================

sub_80022D4:
  ; XREF IN: 0x08031A34(Code_Near_Call), 0x08032266(Code_Near_Call), 0x080326BE(Code_Near_Call), 0x080326D0(Code_Near_Call), 0x08066B22(Code_Near_Call)
  080022D4  002A              CMP     R2, #0
  080022D6  8289              LDRH    R2, [R0,#0xC]
  080022D8  14BF              ITE NE
  080022DA  1143              ORRNE   R1, R2
  080022DC  22EA0101          BICEQ.W R1, R2, R1
  080022E0  8181              STRH    R1, [R0,#0xC]
  080022E2  7047              BX      LR
