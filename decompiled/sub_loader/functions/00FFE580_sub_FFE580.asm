; ============================================================================
; Function: sub_FFE580
; Address:  0x00FFE580 - 0x00FFE588 (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0x00FFE488 (sub_FFE458) [Code_Near_Call]
; ============================================================================

sub_FFE580:
  ; XREF IN: 0x00FFE488(Code_Near_Call)
  00FFE580  79005050          mov.w   #0x5050, r0
  00FFE584  6980              mov.w   r0, @er0
  00FFE586  5470              rts
