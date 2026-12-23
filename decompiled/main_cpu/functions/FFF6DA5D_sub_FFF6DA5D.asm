; ============================================================================
; Function: sub_FFF6DA5D
; Address:  0xFFF6DA5D - 0xFFF6DA6A (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF443F7 (sub_FFF44368) [Code_Near_Call]
; ============================================================================

sub_FFF6DA5D:
  ; XREF IN: 0xFFF443F7(Code_Near_Call)
  FFF6DA5D  EF12              mov.l   r1, r2
  FFF6DA5F  FB12E7200100      mov.l   #byte_120E7, r1  ; XREF OUT: 0x000120E7:byte_120E7
  FFF6DA65  6633              mov.l   #3, r3
  FFF6DA67  7F8F              smovf
  FFF6DA69  02                rts
