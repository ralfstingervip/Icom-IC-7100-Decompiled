; ============================================================================
; Function: sub_803AC5C
; Address:  0x0803AC5C - 0x0803AC68 (size=12 bytes, chunks=1)
; Callers (14):
;   <- 0x0805C514 (sub_805C4E0) [Code_Near_Call]
;   <- 0x0805C678 (sub_805C622) [Code_Near_Call]
;   <- 0x0805CBCC (sub_805CB94) [Code_Near_Call]
;   <- 0x0805CFA6 (sub_805CF54) [Code_Near_Call]
;   <- 0x0805D6E4 (sub_805D6B8) [Code_Near_Call]
;   <- 0x0805E2D8 (sub_805E284) [Code_Near_Call]
;   <- 0x0805F99C (sub_805F8E2) [Code_Near_Call]
;   <- 0x0805FACC (sub_805FAA0) [Code_Near_Call]
;   <- 0x08065B7E (sub_8065B5C) [Code_Near_Call]
;   <- 0x08065DBE (sub_8065D9C) [Code_Near_Call]
;   <- 0x08065E7E (sub_8065E5C) [Code_Near_Call]
;   <- 0x08065F0E (sub_8065E5C) [Code_Near_Call]
;   <- 0x08065FCE (sub_8065F4E) [Code_Near_Call]
;   <- 0x08066D62 (sub_8066D40) [Code_Near_Call]
; Callees (1):
;   -> 0x0803ABC8 (sub_803ABC8) [Code_Near_Jump]
; ============================================================================

sub_803AC5C:
  ; XREF IN: 0x0805C514(Code_Near_Call), 0x0805C678(Code_Near_Call), 0x0805CBCC(Code_Near_Call), 0x0805CFA6(Code_Near_Call), 0x0805D6E4(Code_Near_Call), 0x0805E2D8(Code_Near_Call), 0x0805F99C(Code_Near_Call), 0x0805FACC(Code_Near_Call), ... (+6)
  0803AC5C  18B1              CBZ     R0, locret_803AC66  ; XREF OUT: 0x0803AC66:locret_803AC66
  0803AC5E  012A              CMP     R2, #1
  0803AC60  98BF              IT LS
  0803AC62  FFF7B1BF          BLS.W   sub_803ABC8  ; XREF OUT: 0x0803ABC8:sub_803ABC8
locret_803AC66:
  ; XREF IN: 0x0803AC5C(Code_Near_Jump)
  0803AC66  7047              BX      LR
