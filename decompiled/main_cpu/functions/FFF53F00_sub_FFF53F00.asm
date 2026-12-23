; ============================================================================
; Function: sub_FFF53F00
; Address:  0xFFF53F00 - 0xFFF53F1F (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B9D6 (sub_FFF3B9D6) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF53F00:
  ; XREF IN: 0xFFF3B9D6(Code_Near_Jump)
  FFF53F00  FB52383FF5FF      mov.l   #sub_FFF53F38, r5  ; XREF OUT: 0xFFF53F38:sub_FFF53F38
  FFF53F06  7EA5              push.l  r5
  FFF53F08  6040              sub     #4, sp
  FFF53F0A  F80403            mov.b   #3, 4+var_4[sp]
  FFF53F0D  FB32C6F10000      mov.l   #byte_F1C6, r3  ; XREF OUT: 0x0000F1C6:byte_F1C6
  FFF53F13  6684              mov.l   #8, r4
  FFF53F15  6602              mov.l   #0, r2
  FFF53F17  66E1              mov.l   #0Eh, r1
  FFF53F19  05FE16FC          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF53F1D  6702              rtsd    #2
