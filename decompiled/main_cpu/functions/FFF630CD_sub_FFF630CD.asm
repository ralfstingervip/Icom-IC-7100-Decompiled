; ============================================================================
; Function: sub_FFF630CD
; Address:  0xFFF630CD - 0xFFF630F5 (size=40 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF66775 (sub_FFF665E6) [Code_Near_Call]
;   <- 0xFFF6679E (sub_FFF665E6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF630CD:
  ; XREF IN: 0xFFF66775(Code_Near_Call), 0xFFF6679E(Code_Near_Call)
  FFF630CD  FB42A9160100      mov.l   #byte_116A9, r4  ; XREF OUT: 0x000116A9:byte_116A9
  FFF630D3  FB5288180100      mov.l   #byte_11888, r5  ; XREF OUT: 0x00011888:byte_11888
  FFF630D9  F84406            mov.b   #6, [r4]
  FFF630DC  C351              mov.b   r1, [r5]
  FFF630DE  FB42A8160100      mov.l   #byte_116A8, r4  ; XREF OUT: 0x000116A8:byte_116A8
  FFF630E4  FB522C190000      mov.l   #byte_192C, r5  ; XREF OUT: 0x0000192C:byte_192C
  FFF630EA  F84400            mov.b   #0, [r4]
  FFF630ED  E352              mov.l   r2, [r5]
  FFF630EF  6681              mov.l   #8, r1
  FFF630F1  045FD5F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
