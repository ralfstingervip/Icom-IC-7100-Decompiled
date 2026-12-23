; ============================================================================
; Function: sub_FFF6DA20
; Address:  0xFFF6DA20 - 0xFFF6DA2D (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF443C3 (sub_FFF44368) [Code_Near_Call]
; ============================================================================

sub_FFF6DA20:
  ; XREF IN: 0xFFF443C3(Code_Near_Call)
  FFF6DA20  EF12              mov.l   r1, r2
  FFF6DA22  FB12BF200100      mov.l   #byte_120BF, r1  ; XREF OUT: 0x000120BF:byte_120BF
  FFF6DA28  66C3              mov.l   #0Ch, r3
  FFF6DA2A  7F8F              smovf
  FFF6DA2C  02                rts
