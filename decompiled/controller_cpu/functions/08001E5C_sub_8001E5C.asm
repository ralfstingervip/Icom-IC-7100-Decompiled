; ============================================================================
; Function: sub_8001E5C
; Address:  0x08001E5C - 0x08001E66 (size=10 bytes, chunks=1)
; Callers (43):
;   <- 0x08001AAE (sub_8001A9C) [Code_Near_Call]
;   <- 0x08001AC0 (sub_8001A9C) [Code_Near_Call]
;   <- 0x08001AD2 (sub_8001A9C) [Code_Near_Call]
;   <- 0x08001AEA (sub_8001A9C) [Code_Near_Jump]
;   <- 0x08001B76 (sub_8001B6C) [Code_Near_Call]
;   <- 0x08001B80 (sub_8001B6C) [Code_Near_Call]
;   <- 0x08001B8A (sub_8001B6C) [Code_Near_Call]
;   <- 0x08001B94 (sub_8001B6C) [Code_Near_Call]
;   <- 0x08001B9E (sub_8001B6C) [Code_Near_Call]
;   <- 0x08001BA8 (sub_8001B6C) [Code_Near_Call]
;   <- 0x08001BB2 (sub_8001B6C) [Code_Near_Call]
;   <- 0x08001BBC (sub_8001B6C) [Code_Near_Call]
;   <- 0x08001BC8 (sub_8001B6C) [Code_Near_Call]
;   <- 0x08001BD8 (sub_8001B6C) [Code_Near_Jump]
;   <- 0x08031B14 (sub_8031B00) [Code_Near_Call]
;   <- 0x08031B22 (sub_8031B00) [Code_Near_Call]
;   <- 0x08031B30 (sub_8031B00) [Code_Near_Call]
;   <- 0x08031B40 (sub_8031B00) [Code_Near_Call]
;   <- 0x08031B50 (sub_8031B00) [Code_Near_Call]
;   <- 0x08031B60 (sub_8031B00) [Code_Near_Call]
;   <- 0x08031B70 (sub_8031B00) [Code_Near_Call]
;   <- 0x08064C52 (sub_8064C28) [Code_Near_Call]
;   <- 0x08064C5C (sub_8064C28) [Code_Near_Call]
;   <- 0x08064C66 (sub_8064C28) [Code_Near_Call]
;   <- 0x08064C72 (sub_8064C28) [Code_Near_Call]
;   <- 0x08064C8C (sub_8064C28) [Code_Near_Call]
;   <- 0x08064C98 (sub_8064C28) [Code_Near_Call]
;   <- 0x08064ECE (sub_8064E9C) [Code_Near_Call]
;   <- 0x08064EDC (sub_8064E9C) [Code_Near_Call]
;   <- 0x08064EE6 (sub_8064E9C) [Code_Near_Call]
;   <- 0x08064F7A (sub_8064F6A) [Code_Near_Call]
;   <- 0x08064F84 (sub_8064F6A) [Code_Near_Call]
;   <- 0x08064FAE (sub_8064F6A) [Code_Near_Call]
;   <- 0x08064FB8 (sub_8064F6A) [Code_Near_Call]
;   <- 0x08064FC2 (sub_8064F6A) [Code_Near_Call]
;   <- 0x08064FCE (sub_8064F6A) [Code_Near_Call]
;   <- 0x08064FE4 (sub_8064F6A) [Code_Near_Call]
;   <- 0x08064FF0 (sub_8064F6A) [Code_Near_Call]
;   <- 0x08065094 (sub_8064F6A) [Code_Near_Call]
;   <- 0x080650F4 (sub_8064F6A) [Code_Near_Call]
;   <- 0x08065156 (sub_8064F6A) [Code_Near_Call]
;   <- 0x08065162 (sub_8064F6A) [Code_Near_Call]
;   <- 0x08065222 (sub_8064F6A) [Code_Near_Call]
; ============================================================================

sub_8001E5C:
  ; XREF IN: 0x08001AAE(Code_Near_Call), 0x08001AC0(Code_Near_Call), 0x08001AD2(Code_Near_Call), 0x08001AEA(Code_Near_Jump), 0x08001B76(Code_Near_Call), 0x08001B80(Code_Near_Call), 0x08001B8A(Code_Near_Call), 0x08001B94(Code_Near_Call), ... (+35)
  08001E5C  0AB1              CBZ     R2, loc_8001E62  ; XREF OUT: 0x08001E62:loc_8001E62
  08001E5E  0161              STR     R1, [R0,#0x10]
  08001E60  7047              BX      LR
loc_8001E62:
  ; XREF IN: 0x08001E5C(Code_Near_Jump)
  08001E62  4161              STR     R1, [R0,#0x14]
  08001E64  7047              BX      LR
