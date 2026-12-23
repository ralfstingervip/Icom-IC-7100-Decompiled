; ============================================================================
; Function: sub_FFF230E3
; Address:  0xFFF230E3 - 0xFFF23107 (size=36 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF230E3:
  ; XREF IN: 0xFFF7F54C(Data_Offset)
  FFF230E3  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF230E9  FCFD5F0E          bnot    #7, 0Eh[r5].b
  FFF230ED  6602              mov.l   #0, r2
  FFF230EF  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF230F5  6614              mov.l   #1, r4
  FFF230F7  EF23              mov.l   r2, r3
  FFF230F9  3957BB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF230FC  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF23102  F054              bset    #4, [r5].b
  FFF23104  6611              mov.l   #1, r1
  FFF23106  02                rts
