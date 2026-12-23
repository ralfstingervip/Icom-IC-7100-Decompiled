; ============================================================================
; Function: sub_FFF2D725
; Address:  0xFFF2D725 - 0xFFF2D758 (size=51 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2D4F9 (sub_FFF2D4F9) [Code_Near_Call]
; ============================================================================

sub_FFF2D725:
  ; XREF IN: 0xFFF85BDC(Data_Offset)
  FFF2D725  6E67              pushm   r6-r7
  FFF2D727  6080              sub     #8, sp
  FFF2D729  EF47              mov.l   r4, r7
  FFF2D72B  EF12              mov.l   r1, r2
  FFF2D72D  E303              mov.l   r3, 8+var_8[sp]
  FFF2D72F  C303              mov.b   r3, 8+var_8[sp]
  FFF2D731  F84404            mov.b   #4, [r4]
  FFF2D734  EF03              mov.l   sp, r3
  FFF2D736  710104            add     #8+var_4, sp, r1
  FFF2D739  6614              mov.l   #1, r4
  FFF2D73B  39BEFD            bsr.w   sub_FFF2D4F9  ; XREF OUT: 0xFFF2D4F9:sub_FFF2D4F9
  FFF2D73E  9885              mov.w   8+var_4[sp], r5
  FFF2D740  6606              mov.l   #0, r6
  FFF2D742  7605F1D8          cmp     #-270Fh, r5
  FFF2D746  2908              blt.b   loc_FFF2D74E  ; XREF OUT: 0xFFF2D74E:loc_FFF2D74E
  FFF2D748  76050F27          cmp     #270Fh, r5
  FFF2D74C  2B07              ble.b   loc_FFF2D753  ; XREF OUT: 0xFFF2D753:loc_FFF2D753
loc_FFF2D74E:
  ; XREF IN: 0xFFF2D746(Code_Near_Jump)
  FFF2D74E  6616              mov.l   #1, r6
  FFF2D750  F87402            mov.b   #2, [r7]
loc_FFF2D753:
  ; XREF IN: 0xFFF2D74C(Code_Near_Jump)
  FFF2D753  EF61              mov.l   r6, r1
  FFF2D755  3F6704            rtsd    #10h, r6-r7
