; ============================================================================
; Function: sub_FFF6DA54
; Address:  0xFFF6DA54 - 0xFFF6DA5D (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF443ED (sub_FFF44368) [Code_Near_Call]
; ============================================================================

sub_FFF6DA54:
  ; XREF IN: 0xFFF443ED(Code_Near_Call)
  FFF6DA54  FB52E3200100      mov.l   #byte_120E3, r5  ; XREF OUT: 0x000120E3:byte_120E3
  FFF6DA5A  E351              mov.l   r1, [r5]
  FFF6DA5C  02                rts
