; ============================================================================
; Function: sub_FFF2D184
; Address:  0xFFF2D184 - 0xFFF2D1AC (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF08A93 (sub_FFF0894A) [Code_Near_Call]
; ============================================================================

sub_FFF2D184:
  ; XREF IN: 0xFFF08A93(Code_Near_Call)
  FFF2D184  EF23              mov.l   r2, r3
  FFF2D186  FB22CFC00000      mov.l   #byte_C0CF, r2  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2D18C  B92D              movu.w  0Ah[r2], r5
  FFF2D18E  EF14              mov.l   r1, r4
  FFF2D190  6601              mov.l   #0, r1
  FFF2D192  7555CB            cmp     #-35h, r5
  FFF2D195  2116              bne.b   loc_FFF2D1AB  ; XREF OUT: 0xFFF2D1AB:loc_FFF2D1AB
  FFF2D197  5B44              movu.b  r4, r4
  FFF2D199  FB2252B10000      mov.l   #byte_B152, r2  ; XREF OUT: 0x0000B152:byte_B152
  FFF2D19F  452402            cmp     2[r2], r4
  FFF2D1A2  19                bne.s   loc_FFF2D1AB  ; XREF OUT: 0xFFF2D1AB:loc_FFF2D1AB
  FFF2D1A3  5B33              movu.b  r3, r3
  FFF2D1A5  452301            cmp     1[r2], r3
  FFF2D1A8  1B                bne.s   loc_FFF2D1AB  ; XREF OUT: 0xFFF2D1AB:loc_FFF2D1AB
  FFF2D1A9  6611              mov.l   #1, r1
loc_FFF2D1AB:
  ; XREF IN: 0xFFF2D195(Code_Near_Jump), 0xFFF2D1A2(Code_Near_Jump), 0xFFF2D1A8(Code_Near_Jump)
  FFF2D1AB  02                rts
