; ============================================================================
; Function: sub_FFF4FA47
; Address:  0xFFF4FA47 - 0xFFF4FA50 (size=9 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF3B4B4 (sub_FFF3B4A0) [Code_Near_Call]
;   <- 0xFFF3C741 (sub_FFF3C6FB) [Code_Near_Call]
;   <- 0xFFF4C421 (sub_FFF4C401) [Code_Near_Call]
;   <- 0xFFF4C452 (sub_FFF4C433) [Code_Near_Call]
;   <- 0xFFF56D04 (sub_FFF56CE8) [Code_Near_Call]
; ============================================================================

sub_FFF4FA47:
  ; XREF IN: 0xFFF3B4B4(Code_Near_Call), 0xFFF3C741(Code_Near_Call), 0xFFF4C421(Code_Near_Call), 0xFFF4C452(Code_Near_Call), 0xFFF56D04(Code_Near_Call)
  FFF4FA47  FB52443F0000      mov.l   #byte_3F44, r5  ; XREF OUT: 0x00003F44:byte_3F44
  FFF4FA4D  EC51              mov.l   [r5], r1
  FFF4FA4F  02                rts
