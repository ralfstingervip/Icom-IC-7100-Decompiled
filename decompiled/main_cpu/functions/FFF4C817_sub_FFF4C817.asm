; ============================================================================
; Function: sub_FFF4C817
; Address:  0xFFF4C817 - 0xFFF4C837 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3BA57 (sub_FFF3BA57) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF4D29D (sub_FFF4D29D) [Code_Near_Call]
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF4C817:
  ; XREF IN: 0xFFF3BA57(Code_Near_Jump)
  FFF4C817  05860A00          bsr.a   sub_FFF4D29D  ; XREF OUT: 0xFFF4D29D:sub_FFF4D29D
  FFF4C81B  FB521BCDF4FF      mov.l   #sub_FFF4CD1B, r5  ; XREF OUT: 0xFFF4CD1B:sub_FFF4CD1B
  FFF4C821  EF13              mov.l   r1, r3
  FFF4C823  7EA5              push.l  r5
  FFF4C825  6040              sub     #4, sp
  FFF4C827  F80403            mov.b   #3, 8+var_8[sp]
  FFF4C82A  6684              mov.l   #8, r4
  FFF4C82C  6602              mov.l   #0, r2
  FFF4C82E  754113            mov.l   #13h, r1
  FFF4C831  05E68DFC          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF4C835  6702              rtsd    #2
