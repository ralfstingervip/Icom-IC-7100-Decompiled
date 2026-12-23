; ============================================================================
; Function: sub_FFF5F62D
; Address:  0xFFF5F62D - 0xFFF5F656 (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F6F9 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF616F6 (sub_FFF616F6) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Jump]
; ============================================================================

sub_FFF5F62D:
  ; XREF IN: 0xFFF5F6F9(Code_Near_Call)
  FFF5F62D  FB52B8140000      mov.l   #byte_14B8, r5  ; XREF OUT: 0x000014B8:byte_14B8
  FFF5F633  EC54              mov.l   [r5], r4
  FFF5F635  FB52B4140000      mov.l   #byte_14B4, r5  ; XREF OUT: 0x000014B4:byte_14B4
  FFF5F63B  EC53              mov.l   [r5], r3
  FFF5F63D  FB52B0140000      mov.l   #byte_14B0, r5  ; XREF OUT: 0x000014B0:byte_14B0
  FFF5F643  EC52              mov.l   [r5], r2
  FFF5F645  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5F64B  EC51              mov.l   [r5], r1
  FFF5F64D  39A920            bsr.w   sub_FFF616F6  ; XREF OUT: 0xFFF616F6:sub_FFF616F6
  FFF5F650  754246            mov.l   #46h, r2 ; 'F'
  FFF5F653  380BD9            bra.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
