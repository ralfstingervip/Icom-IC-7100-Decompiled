; ============================================================================
; Function: sub_80022C0
; Address:  0x080022C0 - 0x080022D4 (size=20 bytes, chunks=1)
; Callers (5):
;   <- 0x08001B56 (sub_8001AF4) [Code_Near_Call]
;   <- 0x08031A3C (sub_8031886) [Code_Near_Call]
;   <- 0x0803226E (sub_803217C) [Code_Near_Call]
;   <- 0x08032642 (sub_80325A0) [Code_Near_Call]
;   <- 0x08066B2C (sub_8066AB6) [Code_Near_Call]
; ============================================================================

sub_80022C0:
  ; XREF IN: 0x08001B56(Code_Near_Call), 0x08031A3C(Code_Near_Call), 0x0803226E(Code_Near_Call), 0x08032642(Code_Near_Call), 0x08066B2C(Code_Near_Call)
  080022C0  0029              CMP     R1, #0
  080022C2  0188              LDRH    R1, [R0]
  080022C4  12BF              ITEE NE
  080022C6  41F00101          ORRNE.W R1, R1, #1
  080022CA  4FF6FE72          MOVWEQ  R2, #0xFFFE
  080022CE  1140              ANDEQ   R1, R2
  080022D0  0180              STRH    R1, [R0]
  080022D2  7047              BX      LR
