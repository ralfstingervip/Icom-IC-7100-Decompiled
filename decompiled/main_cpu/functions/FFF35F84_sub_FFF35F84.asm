; ============================================================================
; Function: sub_FFF35F84
; Address:  0xFFF35F84 - 0xFFF35FF2 (size=110 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35D7C (sub_FFF35D6D) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF35F54 (sub_FFF35F54) [Code_Near_Call]
;   -> 0xFFF19693 (sub_FFF19693) [Code_Near_Call]
; ============================================================================

sub_FFF35F84:
  ; XREF IN: 0xFFF35D7C(Code_Near_Call)
  FFF35F84  6601              mov.l   #0, r1
  FFF35F86  05A4D800          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF35F8A  6101              cmp     #0, r1
  FFF35F8C  2017              beq.b   loc_FFF35FA3  ; XREF OUT: 0xFFF35FA3:loc_FFF35FA3
  FFF35F8E  FB3282B90000      mov.l   #byte_B982, r3  ; XREF OUT: 0x0000B982:byte_B982
  FFF35F94  5A34B305          movu.b  5B3h[r3], r4
  FFF35F98  FB521476F8FF      mov.l   #unk_FFF87614, r5  ; XREF OUT: 0xFFF87614:unk_FFF87614
  FFF35F9E  FE6451            mov.l   [r4, r5], r1
  FFF35FA1  2E20              bra.b   loc_FFF35FC1  ; XREF OUT: 0xFFF35FC1:loc_FFF35FC1
loc_FFF35FA3:
  ; XREF IN: 0xFFF35F8C(Code_Near_Jump)
  FFF35FA3  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF35FA9  B04D              movu.b  1[r4], r5
  FFF35FAB  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF35FB1  64F5              and     #0Fh, r5
  FFF35FB3  6195              cmp     #9, r5
  FFF35FB5  1A                bne.s   loc_FFF35FBF  ; XREF OUT: 0xFFF35FBF:loc_FFF35FBF
  FFF35FB6  EC45              mov.l   [r4], r5
  FFF35FB8  705188539C00      add     #9C5388h, r5, r1
  FFF35FBE  0B                bra.s   loc_FFF35FC1  ; XREF OUT: 0xFFF35FC1:loc_FFF35FC1
loc_FFF35FBF:
  ; XREF IN: 0xFFF35FB5(Code_Near_Jump)
  FFF35FBF  EC41              mov.l   [r4], r1
loc_FFF35FC1:
  ; XREF IN: 0xFFF35FA1(Code_Near_Jump), 0xFFF35FBE(Code_Near_Jump)
  FFF35FC1  3993FF            bsr.w   sub_FFF35F54  ; XREF OUT: 0xFFF35F54:sub_FFF35F54
  FFF35FC4  FB328C5EF8FF      mov.l   #unk_FFF85E8C, r3  ; XREF OUT: 0xFFF85E8C:unk_FFF85E8C
  FFF35FCA  FE6135            mov.l   [r1, r3], r5
  FFF35FCD  FB4284070000      mov.l   #byte_784, r4  ; XREF OUT: 0x00000784:byte_784
  FFF35FD3  FB3294070000      mov.l   #byte_794, r3  ; XREF OUT: 0x00000794:byte_794
  FFF35FD9  A0CD              mov.l   r5, 0Ch[r4]
  FFF35FDB  06853503          cmp     0Ch[r3].l, r5
  FFF35FDF  2012              beq.b   loc_FFF35FF1  ; XREF OUT: 0xFFF35FF1:loc_FFF35FF1
  FFF35FE1  A0BD              mov.l   r5, 0Ch[r3]
  FFF35FE3  6651              mov.l   #5, r1
  FFF35FE5  05AE36FE          bsr.a   sub_FFF19693  ; XREF OUT: 0xFFF19693:sub_FFF19693
  FFF35FE9  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF35FEF  F051              bset    #1, [r5].b
loc_FFF35FF1:
  ; XREF IN: 0xFFF35FDF(Code_Near_Jump)
  FFF35FF1  02                rts
