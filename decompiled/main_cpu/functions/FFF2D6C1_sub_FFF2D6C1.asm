; ============================================================================
; Function: sub_FFF2D6C1
; Address:  0xFFF2D6C1 - 0xFFF2D6DF (size=30 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2D6F8 (sub_FFF2D6DF) [Code_Near_Call]
;   <- 0xFFF2E5AA (sub_FFF38DB3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2D4F9 (sub_FFF2D4F9) [Code_Near_Jump]
; ============================================================================

sub_FFF2D6C1:
  ; XREF IN: 0xFFF2D6F8(Code_Near_Call), 0xFFF2E5AA(Code_Near_Call)
  FFF2D6C1  FB5252B10000      mov.l   #byte_B152, r5  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D6C7  5855              movu.b  [r5], r5
  FFF2D6C9  FB42585BF8FF      mov.l   #unk_FFF85B58, r4  ; XREF OUT: 0xFFF85B58:unk_FFF85B58
  FFF2D6CF  751524            mul     #24h, r5 ; '$'
  FFF2D6D2  4B54              add     r5, r4
  FFF2D6D4  EF13              mov.l   r1, r3
  FFF2D6D6  A8C2              mov.l   8[r4], r2
  FFF2D6D8  EC41              mov.l   [r4], r1
  FFF2D6DA  6604              mov.l   #0, r4
  FFF2D6DC  381DFE            bra.w   sub_FFF2D4F9  ; XREF OUT: 0xFFF2D4F9:sub_FFF2D4F9
