; ============================================================================
; Function: sub_FFF5DB4D
; Address:  0xFFF5DB4D - 0xFFF5DB66 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F6D0 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6171E (sub_FFF6171E) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Jump]
; ============================================================================

sub_FFF5DB4D:
  ; XREF IN: 0xFFF5F6D0(Code_Near_Call)
  FFF5DB4D  FB5218150000      mov.l   #byte_1518, r5  ; XREF OUT: 0x00001518:byte_1518
  FFF5DB53  EC52              mov.l   [r5], r2
  FFF5DB55  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5DB5B  EC51              mov.l   [r5], r1
  FFF5DB5D  39C13B            bsr.w   sub_FFF6171E  ; XREF OUT: 0xFFF6171E:sub_FFF6171E
  FFF5DB60  754246            mov.l   #46h, r2 ; 'F'
  FFF5DB63  38FBF3            bra.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
