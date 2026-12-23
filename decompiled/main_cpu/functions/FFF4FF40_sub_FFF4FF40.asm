; ============================================================================
; Function: sub_FFF4FF40
; Address:  0xFFF4FF40 - 0xFFF4FF5A (size=26 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4F3D4 (sub_FFF4F3B3) [Code_Near_Call]
;   <- 0xFFF503E8 (sub_FFF504F8) [Code_Near_Call]
;   <- 0xFFF54F29 (sub_FFF54F27) [Code_Near_Call]
; ============================================================================

sub_FFF4FF40:
  ; XREF IN: 0xFFF4F3D4(Code_Near_Call), 0xFFF503E8(Code_Near_Call), 0xFFF54F29(Code_Near_Call)
  FFF4FF40  5B11              movu.b  r1, r1
  FFF4FF42  FB2220C30000      mov.l   #byte_C320, r2  ; XREF OUT: 0x0000C320:byte_C320
  FFF4FF48  6604              mov.l   #0, r4
  FFF4FF4A  4421              cmp     [r2], r1
  FFF4FF4C  FCDB30            sceq.l  r3
  FFF4FF4F  452101            cmp     1[r2], r1
  FFF4FF52  1B                bne.s   loc_FFF4FF55  ; XREF OUT: 0xFFF4FF55:loc_FFF4FF55
  FFF4FF53  6624              mov.l   #2, r4
loc_FFF4FF55:
  ; XREF IN: 0xFFF4FF52(Code_Near_Jump)
  FFF4FF55  4B43              add     r4, r3
  FFF4FF57  5B31              movu.b  r3, r1
  FFF4FF59  02                rts
