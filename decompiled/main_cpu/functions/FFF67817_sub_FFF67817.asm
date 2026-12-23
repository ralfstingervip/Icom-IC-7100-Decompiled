; ============================================================================
; Function: sub_FFF67817
; Address:  0xFFF67817 - 0xFFF6782F (size=24 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF33C42 (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF33DB8 (sub_FFF33C9F) [Code_Near_Call]
;   <- 0xFFF6BCFD (sub_FFF6BCEC) [Code_Near_Call]
;   <- 0xFFF6BDBE (sub_FFF6BDA3) [Code_Near_Call]
; ============================================================================

sub_FFF67817:
  ; XREF IN: 0xFFF33C42(Code_Near_Call), 0xFFF33DB8(Code_Near_Call), 0xFFF6BCFD(Code_Near_Call), 0xFFF6BDBE(Code_Near_Call)
  FFF67817  FB42D81A0000      mov.l   #byte_1AD8, r4  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF6781D  E1410C            mov.l   30h[r4], [r1]
  FFF67820  FB42941B0000      mov.l   #byte_1B94, r4  ; XREF OUT: 0x00001B94:byte_1B94
  FFF67826  A94D              mov.l   14h[r4], r5
  FFF67828  7615A000          mul     #0A0h, r5
  FFF6782C  E325              mov.l   r5, [r2]
  FFF6782E  02                rts
