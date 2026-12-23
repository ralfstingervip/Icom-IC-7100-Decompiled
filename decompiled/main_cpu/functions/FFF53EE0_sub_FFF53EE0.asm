; ============================================================================
; Function: sub_FFF53EE0
; Address:  0xFFF53EE0 - 0xFFF53F00 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B9D2 (sub_FFF3B9D2) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF53EE0:
  ; XREF IN: 0xFFF3B9D2(Code_Near_Jump)
  FFF53EE0  FB521F3FF5FF      mov.l   #sub_FFF53F1F, r5  ; XREF OUT: 0xFFF53F1F:sub_FFF53F1F
  FFF53EE6  7EA5              push.l  r5
  FFF53EE8  6040              sub     #4, sp
  FFF53EEA  F80400            mov.b   #0, 4+var_4[sp]
  FFF53EED  FB32CEF10000      mov.l   #byte_F1CE, r3  ; XREF OUT: 0x0000F1CE:byte_F1CE
  FFF53EF3  754410            mov.l   #10h, r4
  FFF53EF6  6602              mov.l   #0, r2
  FFF53EF8  66D1              mov.l   #0Dh, r1
  FFF53EFA  051D17FC          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF53EFE  6702              rtsd    #2
