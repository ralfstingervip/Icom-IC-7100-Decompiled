; ============================================================================
; Function: sub_FFF5363A
; Address:  0xFFF5363A - 0xFFF53658 (size=30 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF53CC9 (sub_FFF53CC9) [Code_Near_Call]
;   -> 0xFFF537EE (sub_FFF537EE) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF5363A:
  ; XREF IN: 0xFFF34550(Data_Offset), 0xFFF537C2(Data_Offset)
  FFF5363A  7EA6              push.l  r6
  FFF5363C  EF16              mov.l   r1, r6
  FFF5363E  398B06            bsr.w   sub_FFF53CC9  ; XREF OUT: 0xFFF53CC9:sub_FFF53CC9
  FFF53641  6101              cmp     #0, r1
  FFF53643  210D              bne.b   loc_FFF53650  ; XREF OUT: 0xFFF53650:loc_FFF53650
  FFF53645  39A901            bsr.w   sub_FFF537EE  ; XREF OUT: 0xFFF537EE:sub_FFF537EE
  FFF53648  F86403            mov.b   #3, [r6]
  FFF5364B  052489FE          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF5364F  0C                bra.s   loc_FFF53653  ; XREF OUT: 0xFFF53653:loc_FFF53653
loc_FFF53650:
  ; XREF IN: 0xFFF53643(Code_Near_Jump)
  FFF53650  F86402            mov.b   #2, [r6]
loc_FFF53653:
  ; XREF IN: 0xFFF5364F(Code_Near_Jump)
  FFF53653  6621              mov.l   #2, r1
  FFF53655  3F6601            rtsd    #4, r6-r6
