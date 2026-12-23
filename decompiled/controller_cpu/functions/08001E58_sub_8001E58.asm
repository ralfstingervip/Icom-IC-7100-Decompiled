; ============================================================================
; Function: sub_8001E58
; Address:  0x08001E58 - 0x08001E5C (size=4 bytes, chunks=1)
; Callers (5):
;   <- 0x08031228 (sub_80311C4) [Code_Near_Call]
;   <- 0x08031230 (sub_80311C4) [Code_Near_Call]
;   <- 0x0803124A (sub_80311C4) [Code_Near_Call]
;   <- 0x08031312 (sub_80311C4) [Code_Near_Call]
;   <- 0x080313F4 (sub_80311C4) [Code_Near_Call]
; ============================================================================

sub_8001E58:
  ; XREF IN: 0x08031228(Code_Near_Call), 0x08031230(Code_Near_Call), 0x0803124A(Code_Near_Call), 0x08031312(Code_Near_Call), 0x080313F4(Code_Near_Call)
  08001E58  4161              STR     R1, [R0,#0x14]
  08001E5A  7047              BX      LR
