; ============================================================================
; Function: sub_FFF4F9D2
; Address:  0xFFF4F9D2 - 0xFFF4F9DB (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28B53 (sub_FFF28A97) [Code_Near_Call]
;   <- 0xFFF4B588 (sub_FFF4B548) [Code_Near_Call]
;   <- 0xFFF4BA25 (sub_FFF4B9FF) [Code_Near_Call]
; ============================================================================

sub_FFF4F9D2:
  ; XREF IN: 0xFFF28B53(Code_Near_Call), 0xFFF4B588(Code_Near_Call), 0xFFF4BA25(Code_Near_Call)
  FFF4F9D2  FB52303F0000      mov.l   #byte_3F30, r5  ; XREF OUT: 0x00003F30:byte_3F30
  FFF4F9D8  EC51              mov.l   [r5], r1
  FFF4F9DA  02                rts
