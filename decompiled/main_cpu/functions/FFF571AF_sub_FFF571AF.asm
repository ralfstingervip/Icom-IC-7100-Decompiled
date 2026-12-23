; ============================================================================
; Function: sub_FFF571AF
; Address:  0xFFF571AF - 0xFFF571BA (size=11 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF4CB27 (sub_FFF4CB27) [Code_Near_Jump]
;   <- 0xFFF4CB2F (sub_FFF4CB2B) [Code_Near_Call]
;   <- 0xFFF4CB85 (sub_FFF4CB7D) [Code_Near_Call]
;   <- 0xFFF4CC03 (sub_FFF4CBF0) [Code_Near_Call]
;   <- 0xFFF4D683 (sub_FFF4D683) [Code_Near_Call]
;   <- 0xFFF4D69F (sub_FFF4D69D) [Code_Near_Call]
;   <- 0xFFF4DA99 (sub_FFF4DA8B) [Code_Near_Call]
;   <- 0xFFF4DADD (sub_FFF4DADD) [Code_Near_Call]
;   <- 0xFFF4DAF9 (sub_FFF4DAE7) [Code_Near_Call]
;   <- 0xFFF4DB17 (sub_FFF4DB15) [Code_Near_Call]
;   <- 0xFFF4DB38 (sub_FFF4DB38) [Code_Near_Call]
; ============================================================================

sub_FFF571AF:
  ; XREF IN: 0xFFF4CB27(Code_Near_Jump), 0xFFF4CB2F(Code_Near_Call), 0xFFF4CB85(Code_Near_Call), 0xFFF4CC03(Code_Near_Call), 0xFFF4D683(Code_Near_Call), 0xFFF4D69F(Code_Near_Call), 0xFFF4DA99(Code_Near_Call), 0xFFF4DADD(Code_Near_Call), ... (+3)
  FFF571AF  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF571B5  A8CD              mov.l   0Ch[r4], r5
  FFF571B7  B0D9              movu.b  3[r5], r1
  FFF571B9  02                rts
