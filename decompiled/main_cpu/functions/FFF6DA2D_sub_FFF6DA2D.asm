; ============================================================================
; Function: sub_FFF6DA2D
; Address:  0xFFF6DA2D - 0xFFF6DA3A (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF443CD (sub_FFF44368) [Code_Near_Call]
; ============================================================================

sub_FFF6DA2D:
  ; XREF IN: 0xFFF443CD(Code_Near_Call)
  FFF6DA2D  EF12              mov.l   r1, r2
  FFF6DA2F  FB12CB200100      mov.l   #byte_120CB, r1  ; XREF OUT: 0x000120CB:byte_120CB
  FFF6DA35  6683              mov.l   #8, r3
  FFF6DA37  7F8F              smovf
  FFF6DA39  02                rts
