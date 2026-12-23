; ============================================================================
; Function: sub_FFF50AA5
; Address:  0xFFF50AA5 - 0xFFF50ACC (size=39 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF50A76 (sub_FFF50A76) [Code_Near_Call]
;   -> 0xFFF512D3 (sub_FFF512D3) [Code_Near_Call]
;   -> 0xFFF50BAB (sub_FFF50BAB) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF50AA5:
  ; XREF IN: 0xFFF345FD(Data_Offset), 0xFFF50B5D(Data_Offset)
  FFF50AA5  7EA6              push.l  r6
  FFF50AA7  EF16              mov.l   r1, r6
  FFF50AA9  39CDFF            bsr.w   sub_FFF50A76  ; XREF OUT: 0xFFF50A76:sub_FFF50A76
  FFF50AAC  6101              cmp     #0, r1
  FFF50AAE  210F              bne.b   loc_FFF50ABD  ; XREF OUT: 0xFFF50ABD:loc_FFF50ABD
  FFF50AB0  6601              mov.l   #0, r1
  FFF50AB2  392108            bsr.w   sub_FFF512D3  ; XREF OUT: 0xFFF512D3:sub_FFF512D3
  FFF50AB5  6101              cmp     #0, r1
  FFF50AB7  16                beq.s   loc_FFF50ABD  ; XREF OUT: 0xFFF50ABD:loc_FFF50ABD
  FFF50AB8  F86402            mov.b   #2, [r6]
  FFF50ABB  2E0C              bra.b   loc_FFF50AC7  ; XREF OUT: 0xFFF50AC7:loc_FFF50AC7
loc_FFF50ABD:
  ; XREF IN: 0xFFF50AAE(Code_Near_Jump), 0xFFF50AB7(Code_Near_Jump)
  FFF50ABD  39EE00            bsr.w   sub_FFF50BAB  ; XREF OUT: 0xFFF50BAB:sub_FFF50BAB
  FFF50AC0  F86403            mov.b   #3, [r6]
  FFF50AC3  05ACB4FE          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF50AC7:
  ; XREF IN: 0xFFF50ABB(Code_Near_Jump)
  FFF50AC7  6621              mov.l   #2, r1
  FFF50AC9  3F6601            rtsd    #4, r6-r6
