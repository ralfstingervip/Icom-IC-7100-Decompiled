; ============================================================================
; Function: sub_FFF4F9B7
; Address:  0xFFF4F9B7 - 0xFFF4F9C0 (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28A9B (sub_FFF28A97) [Code_Near_Call]
;   <- 0xFFF4BA2A (sub_FFF4B9FF) [Code_Near_Call]
;   <- 0xFFF4BBB8 (sub_FFF4BB9C) [Code_Near_Call]
; ============================================================================

sub_FFF4F9B7:
  ; XREF IN: 0xFFF28A9B(Code_Near_Call), 0xFFF4BA2A(Code_Near_Call), 0xFFF4BBB8(Code_Near_Call)
  FFF4F9B7  FB52243F0000      mov.l   #byte_3F24, r5  ; XREF OUT: 0x00003F24:byte_3F24
  FFF4F9BD  EC51              mov.l   [r5], r1
  FFF4F9BF  02                rts
