; ============================================================================
; Function: sub_FFF6DA3A
; Address:  0xFFF6DA3A - 0xFFF6DA47 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF443D7 (sub_FFF44368) [Code_Near_Call]
; ============================================================================

sub_FFF6DA3A:
  ; XREF IN: 0xFFF443D7(Code_Near_Call)
  FFF6DA3A  EF12              mov.l   r1, r2
  FFF6DA3C  FB12D3200100      mov.l   #byte_120D3, r1  ; XREF OUT: 0x000120D3:byte_120D3
  FFF6DA42  6683              mov.l   #8, r3
  FFF6DA44  7F8F              smovf
  FFF6DA46  02                rts
