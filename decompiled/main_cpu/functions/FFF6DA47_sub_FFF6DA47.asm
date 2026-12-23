; ============================================================================
; Function: sub_FFF6DA47
; Address:  0xFFF6DA47 - 0xFFF6DA54 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF443E1 (sub_FFF44368) [Code_Near_Call]
; ============================================================================

sub_FFF6DA47:
  ; XREF IN: 0xFFF443E1(Code_Near_Call)
  FFF6DA47  EF12              mov.l   r1, r2
  FFF6DA49  FB12DB200100      mov.l   #byte_120DB, r1  ; XREF OUT: 0x000120DB:byte_120DB
  FFF6DA4F  6683              mov.l   #8, r3
  FFF6DA51  7F8F              smovf
  FFF6DA53  02                rts
