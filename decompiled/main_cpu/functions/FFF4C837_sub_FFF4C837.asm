; ============================================================================
; Function: sub_FFF4C837
; Address:  0xFFF4C837 - 0xFFF4C857 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3BA5B (sub_FFF3BA5B) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF4D2A1 (sub_FFF4D2A1) [Code_Near_Call]
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF4C837:
  ; XREF IN: 0xFFF3BA5B(Code_Near_Jump)
  FFF4C837  056A0A00          bsr.a   sub_FFF4D2A1  ; XREF OUT: 0xFFF4D2A1:sub_FFF4D2A1
  FFF4C83B  FB52CDCDF4FF      mov.l   #sub_FFF4CDCD, r5  ; XREF OUT: 0xFFF4CDCD:sub_FFF4CDCD
  FFF4C841  EF13              mov.l   r1, r3
  FFF4C843  7EA5              push.l  r5
  FFF4C845  6040              sub     #4, sp
  FFF4C847  F80403            mov.b   #3, 8+var_8[sp]
  FFF4C84A  6684              mov.l   #8, r4
  FFF4C84C  6602              mov.l   #0, r2
  FFF4C84E  754114            mov.l   #14h, r1
  FFF4C851  05C68DFC          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF4C855  6702              rtsd    #2
