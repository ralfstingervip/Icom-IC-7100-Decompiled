; ============================================================================
; Function: sub_FFF50A7E
; Address:  0xFFF50A7E - 0xFFF50AA5 (size=39 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF50A76 (sub_FFF50A76) [Code_Near_Call]
;   -> 0xFFF512D3 (sub_FFF512D3) [Code_Near_Call]
;   -> 0xFFF50CA6 (sub_FFF50CA6) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF50A7E:
  ; XREF IN: 0xFFF345CE(Data_Offset), 0xFFF50C7A(Data_Offset)
  FFF50A7E  7EA6              push.l  r6
  FFF50A80  EF16              mov.l   r1, r6
  FFF50A82  39F4FF            bsr.w   sub_FFF50A76  ; XREF OUT: 0xFFF50A76:sub_FFF50A76
  FFF50A85  6101              cmp     #0, r1
  FFF50A87  210F              bne.b   loc_FFF50A96  ; XREF OUT: 0xFFF50A96:loc_FFF50A96
  FFF50A89  6601              mov.l   #0, r1
  FFF50A8B  394808            bsr.w   sub_FFF512D3  ; XREF OUT: 0xFFF512D3:sub_FFF512D3
  FFF50A8E  6101              cmp     #0, r1
  FFF50A90  16                beq.s   loc_FFF50A96  ; XREF OUT: 0xFFF50A96:loc_FFF50A96
  FFF50A91  F86402            mov.b   #2, [r6]
  FFF50A94  2E0C              bra.b   loc_FFF50AA0  ; XREF OUT: 0xFFF50AA0:loc_FFF50AA0
loc_FFF50A96:
  ; XREF IN: 0xFFF50A87(Code_Near_Jump), 0xFFF50A90(Code_Near_Jump)
  FFF50A96  391002            bsr.w   sub_FFF50CA6  ; XREF OUT: 0xFFF50CA6:sub_FFF50CA6
  FFF50A99  F86403            mov.b   #3, [r6]
  FFF50A9C  05D3B4FE          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF50AA0:
  ; XREF IN: 0xFFF50A94(Code_Near_Jump)
  FFF50AA0  6621              mov.l   #2, r1
  FFF50AA2  3F6601            rtsd    #4, r6-r6
