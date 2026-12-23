; ============================================================================
; Function: sub_FFF5F61A
; Address:  0xFFF5F61A - 0xFFF5F62D (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F6FE (sub_FFF5F6C0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6158E (sub_FFF6158E) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Jump]
; ============================================================================

sub_FFF5F61A:
  ; XREF IN: 0xFFF5F6FE(Code_Near_Call)
  FFF5F61A  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5F620  EC51              mov.l   [r5], r1
  FFF5F622  6602              mov.l   #0, r2
  FFF5F624  396A1F            bsr.w   sub_FFF6158E  ; XREF OUT: 0xFFF6158E:sub_FFF6158E
  FFF5F627  754246            mov.l   #46h, r2 ; 'F'
  FFF5F62A  3834D9            bra.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
