; ============================================================================
; Function: sub_FFF5F5F1
; Address:  0xFFF5F5F1 - 0xFFF5F61A (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F703 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF615B6 (sub_FFF615B6) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Jump]
; ============================================================================

sub_FFF5F5F1:
  ; XREF IN: 0xFFF5F703(Code_Near_Call)
  FFF5F5F1  FB52B8140000      mov.l   #byte_14B8, r5  ; XREF OUT: 0x000014B8:byte_14B8
  FFF5F5F7  EC54              mov.l   [r5], r4
  FFF5F5F9  FB52B4140000      mov.l   #byte_14B4, r5  ; XREF OUT: 0x000014B4:byte_14B4
  FFF5F5FF  EC53              mov.l   [r5], r3
  FFF5F601  FB52B0140000      mov.l   #byte_14B0, r5  ; XREF OUT: 0x000014B0:byte_14B0
  FFF5F607  EC52              mov.l   [r5], r2
  FFF5F609  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5F60F  EC51              mov.l   [r5], r1
  FFF5F611  39A51F            bsr.w   sub_FFF615B6  ; XREF OUT: 0xFFF615B6:sub_FFF615B6
  FFF5F614  754246            mov.l   #46h, r2 ; 'F'
  FFF5F617  3847D9            bra.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
