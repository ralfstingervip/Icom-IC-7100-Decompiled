; ============================================================================
; Function: sub_FFF5AF9E
; Address:  0xFFF5AF9E - 0xFFF5AFB2 (size=20 bytes, chunks=1)
; ============================================================================

sub_FFF5AF9E:
  FFF5AF9E  5B14              movu.b  r1, r4
  FFF5AFA0  7541FF            mov.l   #-1, r1
  FFF5AFA3  755419            cmp     #19h, r4
  FFF5AFA6  220B              bgeu.b  loc_FFF5AFB1  ; XREF OUT: 0xFFF5AFB1:loc_FFF5AFB1
  FFF5AFA8  FB5265F10000      mov.l   #byte_F165, r5  ; XREF OUT: 0x0000F165:byte_F165
  FFF5AFAE  FEC451            movu.b  [r4, r5], r1
loc_FFF5AFB1:
  ; XREF IN: 0xFFF5AFA6(Code_Near_Jump)
  FFF5AFB1  02                rts
