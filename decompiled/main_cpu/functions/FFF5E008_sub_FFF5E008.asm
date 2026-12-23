; ============================================================================
; Function: sub_FFF5E008
; Address:  0xFFF5E008 - 0xFFF5E021 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F6DC (sub_FFF5F6C0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF61476 (sub_FFF61476) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Jump]
; ============================================================================

sub_FFF5E008:
  ; XREF IN: 0xFFF5F6DC(Code_Near_Call)
  FFF5E008  FB5208150000      mov.l   #byte_1508, r5  ; XREF OUT: 0x00001508:byte_1508
  FFF5E00E  EC52              mov.l   [r5], r2
  FFF5E010  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5E016  EC51              mov.l   [r5], r1
  FFF5E018  395E34            bsr.w   sub_FFF61476  ; XREF OUT: 0xFFF61476:sub_FFF61476
  FFF5E01B  754244            mov.l   #44h, r2 ; 'D'
  FFF5E01E  3840EF            bra.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
