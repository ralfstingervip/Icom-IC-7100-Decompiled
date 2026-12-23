; ============================================================================
; Function: sub_FFF6DA17
; Address:  0xFFF6DA17 - 0xFFF6DA20 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF443B9 (sub_FFF44368) [Code_Near_Call]
; ============================================================================

sub_FFF6DA17:
  ; XREF IN: 0xFFF443B9(Code_Near_Call)
  FFF6DA17  FB52BE200100      mov.l   #byte_120BE, r5  ; XREF OUT: 0x000120BE:byte_120BE
  FFF6DA1D  C351              mov.b   r1, [r5]
  FFF6DA1F  02                rts
