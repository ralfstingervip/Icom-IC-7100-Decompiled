; ============================================================================
; Function: sub_FFF5F656
; Address:  0xFFF5F656 - 0xFFF5F679 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F6F4 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF61606 (sub_FFF61606) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Jump]
; ============================================================================

sub_FFF5F656:
  ; XREF IN: 0xFFF5F6F4(Code_Near_Call)
  FFF5F656  FB52B8140000      mov.l   #byte_14B8, r5  ; XREF OUT: 0x000014B8:byte_14B8
  FFF5F65C  EC54              mov.l   [r5], r4
  FFF5F65E  FB52B4140000      mov.l   #byte_14B4, r5  ; XREF OUT: 0x000014B4:byte_14B4
  FFF5F664  EC52              mov.l   [r5], r2
  FFF5F666  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5F66C  EC51              mov.l   [r5], r1
  FFF5F66E  6603              mov.l   #0, r3
  FFF5F670  39961F            bsr.w   sub_FFF61606  ; XREF OUT: 0xFFF61606:sub_FFF61606
  FFF5F673  754246            mov.l   #46h, r2 ; 'F'
  FFF5F676  38E8D8            bra.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
