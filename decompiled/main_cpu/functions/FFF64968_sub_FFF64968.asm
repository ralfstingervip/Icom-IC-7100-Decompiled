; ============================================================================
; Function: sub_FFF64968
; Address:  0xFFF64968 - 0xFFF649B2 (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64740 (sub_FFF646A8) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF6438C (sub_FFF6438C) [Code_Near_Call]
;   -> 0xFFF61CBE (sub_FFF61CBE) [Code_Near_Call]
;   -> 0xFFF62870 (sub_FFF62870) [Code_Near_Call]
; ============================================================================

sub_FFF64968:
  ; XREF IN: 0xFFF64740(Code_Near_Call)
  FFF64968  6E67              pushm   r6-r7
  FFF6496A  EF16              mov.l   r1, r6
  FFF6496C  EF27              mov.l   r2, r7
  FFF6496E  FB1254180100      mov.l   #byte_11854, r1  ; XREF OUT: 0x00011854:byte_11854
  FFF64974  6603              mov.l   #0, r3
  FFF64976  EF62              mov.l   r6, r2
  FFF64978  3914FA            bsr.w   sub_FFF6438C  ; XREF OUT: 0xFFF6438C:sub_FFF6438C
  FFF6497B  C371              mov.b   r1, [r7]
  FFF6497D  6101              cmp     #0, r1
  FFF6497F  2120              bne.b   loc_FFF6499F  ; XREF OUT: 0xFFF6499F:loc_FFF6499F
  FFF64981  FB42D8180000      mov.l   #byte_18D8, r4  ; XREF OUT: 0x000018D8:byte_18D8
  FFF64987  EC61              mov.l   [r6], r1
  FFF64989  EC42              mov.l   [r4], r2
  FFF6498B  6603              mov.l   #0, r3
  FFF6498D  3931D3            bsr.w   sub_FFF61CBE  ; XREF OUT: 0xFFF61CBE:sub_FFF61CBE
  FFF64990  EC61              mov.l   [r6], r1
  FFF64992  6602              mov.l   #0, r2
  FFF64994  39DCDE            bsr.w   sub_FFF62870  ; XREF OUT: 0xFFF62870:sub_FFF62870
  FFF64997  C371              mov.b   r1, [r7]
  FFF64999  F866FF            mov.l   #-1, [r6]
  FFF6499C  3F6702            rtsd    #8, r6-r7
loc_FFF6499F:
  ; XREF IN: 0xFFF6497F(Code_Near_Jump)
  FFF6499F  FB42D8180000      mov.l   #byte_18D8, r4  ; XREF OUT: 0x000018D8:byte_18D8
  FFF649A5  EC45              mov.l   [r4], r5
  FFF649A7  F85401            mov.b   #1, [r5]
  FFF649AA  EC45              mov.l   [r4], r5
  FFF649AC  3C5100            mov.b   #0, 1[r5]
  FFF649AF  3F6702            rtsd    #8, r6-r7
