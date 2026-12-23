; ============================================================================
; Function: sub_FFF6DA6A
; Address:  0xFFF6DA6A - 0xFFF6DA77 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF44401 (sub_FFF44368) [Code_Near_Call]
; ============================================================================

sub_FFF6DA6A:
  ; XREF IN: 0xFFF44401(Code_Near_Call)
  FFF6DA6A  EF12              mov.l   r1, r2
  FFF6DA6C  FB12EA200100      mov.l   #byte_120EA, r1  ; XREF OUT: 0x000120EA:byte_120EA
  FFF6DA72  6633              mov.l   #3, r3
  FFF6DA74  7F8F              smovf
  FFF6DA76  02                rts
