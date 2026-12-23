; ============================================================================
; Function: sub_FFF202A9
; Address:  0xFFF202A9 - 0xFFF20326 (size=125 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF4CB27 (sub_FFF4CB27) [Code_Near_Call]
;   -> 0xFFF4CB2B (sub_FFF4CB2B) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF202A9:
  ; XREF IN: 0xFFF7F884(Data_Offset)
  FFF202A9  6E68              pushm   r6-r8
  FFF202AB  6606              mov.l   #0, r6
  FFF202AD  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF202B3  6618              mov.l   #1, r8
  FFF202B5  EF67              mov.l   r6, r7
  FFF202B7  F456              btst    #6, [r5].b
  FFF202B9  211A              bne.b   loc_FFF202D3  ; XREF OUT: 0xFFF202D3:loc_FFF202D3
  FFF202BB  F457              btst    #7, [r5].b
  FFF202BD  11                beq.s   loc_FFF202C6  ; XREF OUT: 0xFFF202C6:loc_FFF202C6
  FFF202BE  056DA503          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF202C2  6101              cmp     #0, r1
  FFF202C4  210F              bne.b   loc_FFF202D3  ; XREF OUT: 0xFFF202D3:loc_FFF202D3
loc_FFF202C6:
  ; XREF IN: 0xFFF202BD(Code_Near_Jump)
  FFF202C6  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF202CC  6616              mov.l   #1, r6
  FFF202CE  F457              btst    #7, [r5].b
  FFF202D0  1B                bne.s   loc_FFF202D3  ; XREF OUT: 0xFFF202D3:loc_FFF202D3
  FFF202D1  6617              mov.l   #1, r7
loc_FFF202D3:
  ; XREF IN: 0xFFF202B9(Code_Near_Jump), 0xFFF202C4(Code_Near_Jump), 0xFFF202D0(Code_Near_Jump)
  FFF202D3  0554C802          bsr.a   sub_FFF4CB27  ; XREF OUT: 0xFFF4CB27:sub_FFF4CB27
  FFF202D7  6111              cmp     #1, r1
  FFF202D9  2133              bne.b   loc_FFF2030C  ; XREF OUT: 0xFFF2030C:loc_FFF2030C
  FFF202DB  6106              cmp     #0, r6
  FFF202DD  2010              beq.b   loc_FFF202ED  ; XREF OUT: 0xFFF202ED:loc_FFF202ED
  FFF202DF  6611              mov.l   #1, r1
  FFF202E1  054AC802          bsr.a   sub_FFF4CB2B  ; XREF OUT: 0xFFF4CB2B:sub_FFF4CB2B
  FFF202E5  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF202EB  F054              bset    #4, [r5].b
loc_FFF202ED:
  ; XREF IN: 0xFFF202DD(Code_Near_Jump)
  FFF202ED  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF202F3  6107              cmp     #0, r7
  FFF202F5  17                beq.s   loc_FFF202FC  ; XREF OUT: 0xFFF202FC:loc_FFF202FC
  FFF202F6  FB122603F2FF      mov.l   #sub_FFF20326, r1  ; XREF OUT: 0xFFF20326:sub_FFF20326
loc_FFF202FC:
  ; XREF IN: 0xFFF202F5(Code_Near_Jump)
  FFF202FC  FB223003F2FF      mov.l   #sub_FFF20330, r2  ; XREF OUT: 0xFFF20330:sub_FFF20330
  FFF20302  6604              mov.l   #0, r4
  FFF20304  7543C8            mov.l   #-38h, r3
  FFF20307  3949E9            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2030A  2E17              bra.b   loc_FFF20321  ; XREF OUT: 0xFFF20321:loc_FFF20321
loc_FFF2030C:
  ; XREF IN: 0xFFF202D9(Code_Near_Jump)
  FFF2030C  6106              cmp     #0, r6
  FFF2030E  2011              beq.b   loc_FFF2031F  ; XREF OUT: 0xFFF2031F:loc_FFF2031F
  FFF20310  6611              mov.l   #1, r1
  FFF20312  0519C802          bsr.a   sub_FFF4CB2B  ; XREF OUT: 0xFFF4CB2B:sub_FFF4CB2B
  FFF20316  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2031C  F054              bset    #4, [r5].b
  FFF2031E  0B                bra.s   loc_FFF20321  ; XREF OUT: 0xFFF20321:loc_FFF20321
loc_FFF2031F:
  ; XREF IN: 0xFFF2030E(Code_Near_Jump)
  FFF2031F  6628              mov.l   #2, r8
loc_FFF20321:
  ; XREF IN: 0xFFF2030A(Code_Near_Jump), 0xFFF2031E(Code_Near_Jump)
  FFF20321  EF81              mov.l   r8, r1
  FFF20323  3F6803            rtsd    #0Ch, r6-r8
