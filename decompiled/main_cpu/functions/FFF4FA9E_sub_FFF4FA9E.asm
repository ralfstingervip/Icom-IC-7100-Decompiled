; ============================================================================
; Function: sub_FFF4FA9E
; Address:  0xFFF4FA9E - 0xFFF4FAAD (size=15 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF4D492 (sub_FFF4D48E) [Code_Near_Call]
;   <- 0xFFF4D4B6 (sub_FFF4D4B0) [Code_Near_Call]
;   <- 0xFFF4D4D3 (sub_FFF4D4CD) [Code_Near_Call]
;   <- 0xFFF4D4EC (sub_FFF4D4E8) [Code_Near_Call]
;   <- 0xFFF4D516 (sub_FFF4D50E) [Code_Near_Call]
;   <- 0xFFF4D553 (sub_FFF4D54B) [Code_Near_Call]
;   <- 0xFFF4D580 (sub_FFF4D576) [Code_Near_Call]
; ============================================================================

sub_FFF4FA9E:
  ; XREF IN: 0xFFF4D492(Code_Near_Call), 0xFFF4D4B6(Code_Near_Call), 0xFFF4D4D3(Code_Near_Call), 0xFFF4D4EC(Code_Near_Call), 0xFFF4D516(Code_Near_Call), 0xFFF4D553(Code_Near_Call), 0xFFF4D580(Code_Near_Call)
  FFF4FA9E  5B11              movu.b  r1, r1
  FFF4FAA0  FB52743F0000      mov.l   #byte_3F74, r5  ; XREF OUT: 0x00003F74:byte_3F74
  FFF4FAA6  6C21              shll    #2, r1
  FFF4FAA8  4B15              add     r1, r5
  FFF4FAAA  EC51              mov.l   [r5], r1
  FFF4FAAC  02                rts
