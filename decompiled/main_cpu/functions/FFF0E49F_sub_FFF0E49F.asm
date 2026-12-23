; ============================================================================
; Function: sub_FFF0E49F
; Address:  0xFFF0E49F - 0xFFF0E4BE (size=31 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF05841 (sub_FFF05814) [Code_Near_Call]
;   <- 0xFFF059B0 (sub_FFF05910) [Code_Near_Call]
;   <- 0xFFF128C1 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF128EB (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF35E02 (sub_FFF35D9B) [Code_Near_Call]
;   <- 0xFFF35F24 (sub_FFF35F20) [Code_Near_Call]
;   <- 0xFFF3ECC3 (sub_FFF3EC8D) [Code_Near_Call]
;   <- 0xFFF3ECD5 (sub_FFF3EC8D) [Code_Near_Call]
; ============================================================================

sub_FFF0E49F:
  ; XREF IN: 0xFFF05841(Code_Near_Call), 0xFFF059B0(Code_Near_Call), 0xFFF128C1(Code_Near_Call), 0xFFF128EB(Code_Near_Call), 0xFFF35E02(Code_Near_Call), 0xFFF35F24(Code_Near_Call), 0xFFF3ECC3(Code_Near_Call), 0xFFF3ECD5(Code_Near_Call)
  FFF0E49F  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0E4A5  593520            movu.b  20h[r3], r5
  FFF0E4A8  EF14              mov.l   r1, r4
  FFF0E4AA  6105              cmp     #0, r5
  FFF0E4AC  200F              beq.b   loc_FFF0E4BB  ; XREF OUT: 0xFFF0E4BB:loc_FFF0E4BB
  FFF0E4AE  5B44              movu.b  r4, r4
  FFF0E4B0  6124              cmp     #2, r4
  FFF0E4B2  1C                bne.s   loc_FFF0E4B6  ; XREF OUT: 0xFFF0E4B6:loc_FFF0E4B6
  FFF0E4B3  6634              mov.l   #3, r4
  FFF0E4B5  0E                bra.s   loc_FFF0E4BB  ; XREF OUT: 0xFFF0E4BB:loc_FFF0E4BB
loc_FFF0E4B6:
  ; XREF IN: 0xFFF0E4B2(Code_Near_Jump)
  FFF0E4B6  6134              cmp     #3, r4
  FFF0E4B8  1B                bne.s   loc_FFF0E4BB  ; XREF OUT: 0xFFF0E4BB:loc_FFF0E4BB
  FFF0E4B9  6624              mov.l   #2, r4
loc_FFF0E4BB:
  ; XREF IN: 0xFFF0E4AC(Code_Near_Jump), 0xFFF0E4B5(Code_Near_Jump), 0xFFF0E4B8(Code_Near_Jump)
  FFF0E4BB  5B41              movu.b  r4, r1
  FFF0E4BD  02                rts
