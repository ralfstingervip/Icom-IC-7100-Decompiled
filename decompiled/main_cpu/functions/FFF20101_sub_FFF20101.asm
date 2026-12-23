; ============================================================================
; Function: sub_FFF20101
; Address:  0xFFF20101 - 0xFFF20125 (size=36 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF20125 (sub_FFF20125) [Code_Near_Call]
; ============================================================================

sub_FFF20101:
  ; XREF IN: 0xFFF7F844(Data_Offset)
  FFF20101  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF20107  5845              movu.b  [r4], r5
  FFF20109  755530            cmp     #30h, r5 ; '0'
  FFF2010C  2113              bne.b   loc_FFF2011F  ; XREF OUT: 0xFFF2011F:loc_FFF2011F
  FFF2010E  FB222501F2FF      mov.l   #sub_FFF20125, r2  ; XREF OUT: 0xFFF20125:sub_FFF20125
  FFF20114  6604              mov.l   #0, r4
  FFF20116  754325            mov.l   #25h, r3 ; '%'
  FFF20119  EF21              mov.l   r2, r1
  FFF2011B  3935EB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2011E  0C                bra.s   loc_FFF20122  ; XREF OUT: 0xFFF20122:loc_FFF20122
loc_FFF2011F:
  ; XREF IN: 0xFFF2010C(Code_Near_Jump)
  FFF2011F  390600            bsr.w   sub_FFF20125  ; XREF OUT: 0xFFF20125:sub_FFF20125
loc_FFF20122:
  ; XREF IN: 0xFFF2011E(Code_Near_Jump)
  FFF20122  6611              mov.l   #1, r1
  FFF20124  02                rts
