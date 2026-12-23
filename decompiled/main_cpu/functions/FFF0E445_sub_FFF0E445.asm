; ============================================================================
; Function: sub_FFF0E445
; Address:  0xFFF0E445 - 0xFFF0E44E (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6592D (sub_FFF65922) [Code_Near_Call]
;   <- 0xFFF6A13E (sub_FFF6A105) [Code_Near_Call]
; ============================================================================

sub_FFF0E445:
  ; XREF IN: 0xFFF6592D(Code_Near_Call), 0xFFF6A13E(Code_Near_Call)
  FFF0E445  FB426F8B0000      mov.l   #byte_8B6F, r4  ; XREF OUT: 0x00008B6F:byte_8B6F
  FFF0E44B  5841              movu.b  [r4], r1
  FFF0E44D  02                rts
