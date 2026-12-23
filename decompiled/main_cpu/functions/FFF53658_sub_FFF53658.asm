; ============================================================================
; Function: sub_FFF53658
; Address:  0xFFF53658 - 0xFFF53676 (size=30 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF53CC9 (sub_FFF53CC9) [Code_Near_Call]
;   -> 0xFFF53710 (sub_FFF53710) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF53658:
  ; XREF IN: 0xFFF3458F(Data_Offset), 0xFFF536DE(Data_Offset)
  FFF53658  7EA6              push.l  r6
  FFF5365A  EF16              mov.l   r1, r6
  FFF5365C  396D06            bsr.w   sub_FFF53CC9  ; XREF OUT: 0xFFF53CC9:sub_FFF53CC9
  FFF5365F  6101              cmp     #0, r1
  FFF53661  210D              bne.b   loc_FFF5366E  ; XREF OUT: 0xFFF5366E:loc_FFF5366E
  FFF53663  39AD00            bsr.w   sub_FFF53710  ; XREF OUT: 0xFFF53710:sub_FFF53710
  FFF53666  F86403            mov.b   #3, [r6]
  FFF53669  050689FE          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF5366D  0C                bra.s   loc_FFF53671  ; XREF OUT: 0xFFF53671:loc_FFF53671
loc_FFF5366E:
  ; XREF IN: 0xFFF53661(Code_Near_Jump)
  FFF5366E  F86402            mov.b   #2, [r6]
loc_FFF53671:
  ; XREF IN: 0xFFF5366D(Code_Near_Jump)
  FFF53671  6621              mov.l   #2, r1
  FFF53673  3F6601            rtsd    #4, r6-r6
