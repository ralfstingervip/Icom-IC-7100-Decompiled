; ============================================================================
; Function: sub_FFF4F9C0
; Address:  0xFFF4F9C0 - 0xFFF4F9C9 (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28AE3 (sub_FFF28A97) [Code_Near_Call]
;   <- 0xFFF4BA1A (sub_FFF4B9FF) [Code_Near_Call]
;   <- 0xFFF4BBAA (sub_FFF4BB9C) [Code_Near_Call]
; ============================================================================

sub_FFF4F9C0:
  ; XREF IN: 0xFFF28AE3(Code_Near_Call), 0xFFF4BA1A(Code_Near_Call), 0xFFF4BBAA(Code_Near_Call)
  FFF4F9C0  FB52283F0000      mov.l   #byte_3F28, r5  ; XREF OUT: 0x00003F28:byte_3F28
  FFF4F9C6  EC51              mov.l   [r5], r1
  FFF4F9C8  02                rts
