; ============================================================================
; Function: sub_FFF03199
; Address:  0xFFF03199 - 0xFFF031A2 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF39838 (sub_FFF18866) [Code_Near_Call]
;   <- 0xFFF406E7 (sub_FFF4068F) [Code_Near_Call]
; ============================================================================

sub_FFF03199:
  ; XREF IN: 0xFFF39838(Code_Near_Call), 0xFFF406E7(Code_Near_Call)
  FFF03199  FB52F0880000      mov.l   #byte_88F0, r5  ; XREF OUT: 0x000088F0:byte_88F0
  FFF0319F  C351              mov.b   r1, [r5]
  FFF031A1  02                rts
