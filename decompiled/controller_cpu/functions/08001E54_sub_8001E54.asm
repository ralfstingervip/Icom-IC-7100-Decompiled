; ============================================================================
; Function: sub_8001E54
; Address:  0x08001E54 - 0x08001E58 (size=4 bytes, chunks=1)
; Callers (4):
;   <- 0x080311DE (sub_80311C4) [Code_Near_Call]
;   <- 0x08031220 (sub_80311C4) [Code_Near_Call]
;   <- 0x08031238 (sub_80311C4) [Code_Near_Call]
;   <- 0x08031274 (sub_80311C4) [Code_Near_Call]
; ============================================================================

sub_8001E54:
  ; XREF IN: 0x080311DE(Code_Near_Call), 0x08031220(Code_Near_Call), 0x08031238(Code_Near_Call), 0x08031274(Code_Near_Call)
  08001E54  0161              STR     R1, [R0,#0x10]
  08001E56  7047              BX      LR
