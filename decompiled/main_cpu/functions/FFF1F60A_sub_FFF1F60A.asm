; ============================================================================
; Function: sub_FFF1F60A
; Address:  0xFFF1F60A - 0xFFF1F667 (size=93 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF4CB27 (sub_FFF4CB27) [Code_Near_Call]
;   -> 0xFFF58D4D (sub_FFF58D4D) [Code_Near_Call]
;   -> 0xFFF58C82 (sub_FFF58C82) [Code_Near_Call]
;   -> 0xFFF58C9A (sub_FFF58C9A) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1F60A:
  ; XREF IN: 0xFFF7F6BC(Data_Offset)
  FFF1F60A  6E67              pushm   r6-r7
  FFF1F60C  FB5297C70000      mov.l   #byte_C797, r5  ; XREF OUT: 0x0000C797:byte_C797
  FFF1F612  5E576504          movu.w  8CAh[r5], r7
  FFF1F616  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F61C  6626              mov.l   #2, r6
  FFF1F61E  F55732            btst    #7, 32h[r5].b
  FFF1F621  2132              bne.b   loc_FFF1F653  ; XREF OUT: 0xFFF1F653:loc_FFF1F653
  FFF1F623  0504D502          bsr.a   sub_FFF4CB27  ; XREF OUT: 0xFFF4CB27:sub_FFF4CB27
  FFF1F627  6111              cmp     #1, r1
  FFF1F629  202A              beq.b   loc_FFF1F653  ; XREF OUT: 0xFFF1F653:loc_FFF1F653
  FFF1F62B  EF71              mov.l   r7, r1
  FFF1F62D  05209703          bsr.a   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF1F631  6101              cmp     #0, r1
  FFF1F633  2020              beq.b   loc_FFF1F653  ; XREF OUT: 0xFFF1F653:loc_FFF1F653
  FFF1F635  EF71              mov.l   r7, r1
  FFF1F637  054B9603          bsr.a   sub_FFF58C82  ; XREF OUT: 0xFFF58C82:sub_FFF58C82
  FFF1F63B  6101              cmp     #0, r1
  FFF1F63D  1C                bne.s   loc_FFF1F641  ; XREF OUT: 0xFFF1F641:loc_FFF1F641
  FFF1F63E  6611              mov.l   #1, r1
  FFF1F640  0B                bra.s   loc_FFF1F643  ; XREF OUT: 0xFFF1F643:loc_FFF1F643
loc_FFF1F641:
  ; XREF IN: 0xFFF1F63D(Code_Near_Jump)
  FFF1F641  6601              mov.l   #0, r1
loc_FFF1F643:
  ; XREF IN: 0xFFF1F640(Code_Near_Jump)
  FFF1F643  EF72              mov.l   r7, r2
  FFF1F645  05559603          bsr.a   sub_FFF58C9A  ; XREF OUT: 0xFFF58C9A:sub_FFF58C9A
  FFF1F649  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1F64F  F054              bset    #4, [r5].b
  FFF1F651  6616              mov.l   #1, r6
loc_FFF1F653:
  ; XREF IN: 0xFFF1F621(Code_Near_Jump), 0xFFF1F629(Code_Near_Jump), 0xFFF1F633(Code_Near_Jump)
  FFF1F653  6602              mov.l   #0, r2
  FFF1F655  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1F65B  6614              mov.l   #1, r4
  FFF1F65D  EF23              mov.l   r2, r3
  FFF1F65F  39F1F5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F662  EF61              mov.l   r6, r1
  FFF1F664  3F6702            rtsd    #8, r6-r7
