; ============================================================================
; Function: sub_FFF200B9
; Address:  0xFFF200B9 - 0xFFF200DD (size=36 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF200DD (sub_FFF200DD) [Code_Near_Call]
; ============================================================================

sub_FFF200B9:
  ; XREF IN: 0xFFF7F83C(Data_Offset)
  FFF200B9  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF200BF  5845              movu.b  [r4], r5
  FFF200C1  755530            cmp     #30h, r5 ; '0'
  FFF200C4  2113              bne.b   loc_FFF200D7  ; XREF OUT: 0xFFF200D7:loc_FFF200D7
  FFF200C6  FB22DD00F2FF      mov.l   #sub_FFF200DD, r2  ; XREF OUT: 0xFFF200DD:sub_FFF200DD
  FFF200CC  6604              mov.l   #0, r4
  FFF200CE  754325            mov.l   #25h, r3 ; '%'
  FFF200D1  EF21              mov.l   r2, r1
  FFF200D3  397DEB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF200D6  0C                bra.s   loc_FFF200DA  ; XREF OUT: 0xFFF200DA:loc_FFF200DA
loc_FFF200D7:
  ; XREF IN: 0xFFF200C4(Code_Near_Jump)
  FFF200D7  390600            bsr.w   sub_FFF200DD  ; XREF OUT: 0xFFF200DD:sub_FFF200DD
loc_FFF200DA:
  ; XREF IN: 0xFFF200D6(Code_Near_Jump)
  FFF200DA  6611              mov.l   #1, r1
  FFF200DC  02                rts
