; ============================================================================
; Function: sub_FFF43573
; Address:  0xFFF43573 - 0xFFF43580 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C835 (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF43573:
  ; XREF IN: 0xFFF1C835(Code_Near_Call)
  FFF43573  6605              mov.l   #0, r5
  FFF43575  FB4234BF0000      mov.l   #byte_BF34, r4  ; XREF OUT: 0x0000BF34:byte_BF34
  FFF4357B  D345              mov.w   r5, [r4]
  FFF4357D  80C5              mov.b   r5, 2[r4]
  FFF4357F  02                rts
