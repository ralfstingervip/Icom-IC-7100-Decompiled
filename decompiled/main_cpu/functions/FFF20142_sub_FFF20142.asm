; ============================================================================
; Function: sub_FFF20142
; Address:  0xFFF20142 - 0xFFF20166 (size=36 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF20166 (sub_FFF20166) [Code_Near_Call]
; ============================================================================

sub_FFF20142:
  ; XREF IN: 0xFFF7F84C(Data_Offset)
  FFF20142  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF20148  5845              movu.b  [r4], r5
  FFF2014A  755530            cmp     #30h, r5 ; '0'
  FFF2014D  2113              bne.b   loc_FFF20160  ; XREF OUT: 0xFFF20160:loc_FFF20160
  FFF2014F  FB226601F2FF      mov.l   #sub_FFF20166, r2  ; XREF OUT: 0xFFF20166:sub_FFF20166
  FFF20155  6604              mov.l   #0, r4
  FFF20157  754325            mov.l   #25h, r3 ; '%'
  FFF2015A  EF21              mov.l   r2, r1
  FFF2015C  39F4EA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2015F  0C                bra.s   loc_FFF20163  ; XREF OUT: 0xFFF20163:loc_FFF20163
loc_FFF20160:
  ; XREF IN: 0xFFF2014D(Code_Near_Jump)
  FFF20160  390600            bsr.w   sub_FFF20166  ; XREF OUT: 0xFFF20166:sub_FFF20166
loc_FFF20163:
  ; XREF IN: 0xFFF2015F(Code_Near_Jump)
  FFF20163  6611              mov.l   #1, r1
  FFF20165  02                rts
