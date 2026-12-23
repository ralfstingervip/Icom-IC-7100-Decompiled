; ============================================================================
; Function: sub_FFF5F5C8
; Address:  0xFFF5F5C8 - 0xFFF5F5F1 (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F708 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF615DE (sub_FFF615DE) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Jump]
; ============================================================================

sub_FFF5F5C8:
  ; XREF IN: 0xFFF5F708(Code_Near_Call)
  FFF5F5C8  FB52B8140000      mov.l   #byte_14B8, r5  ; XREF OUT: 0x000014B8:byte_14B8
  FFF5F5CE  EC54              mov.l   [r5], r4
  FFF5F5D0  FB52B4140000      mov.l   #byte_14B4, r5  ; XREF OUT: 0x000014B4:byte_14B4
  FFF5F5D6  EC53              mov.l   [r5], r3
  FFF5F5D8  FB52B0140000      mov.l   #byte_14B0, r5  ; XREF OUT: 0x000014B0:byte_14B0
  FFF5F5DE  EC52              mov.l   [r5], r2
  FFF5F5E0  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5F5E6  EC51              mov.l   [r5], r1
  FFF5F5E8  39F61F            bsr.w   sub_FFF615DE  ; XREF OUT: 0xFFF615DE:sub_FFF615DE
  FFF5F5EB  754246            mov.l   #46h, r2 ; 'F'
  FFF5F5EE  3870D9            bra.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
