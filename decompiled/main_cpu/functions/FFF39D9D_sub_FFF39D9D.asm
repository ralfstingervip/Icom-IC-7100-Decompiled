; ============================================================================
; Function: sub_FFF39D9D
; Address:  0xFFF39D9D - 0xFFF39DF8 (size=91 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF39BDB (sub_FFF39BC9) [Code_Near_Call]
;   <- 0xFFF39BF6 (sub_FFF39BE4) [Code_Near_Call]
;   <- 0xFFF39CCC (sub_FFF39CB3) [Code_Near_Call]
;   <- 0xFFF39CEE (sub_FFF39CD5) [Code_Near_Call]
;   <- 0xFFF39D8F (sub_FFF39D8D) [Code_Near_Call]
;   <- 0xFFF39D9A (sub_FFF39D98) [Code_Near_Jump]
;   <- 0xFFF3AA42 (sub_FFF3A9FB) [Code_Near_Jump]
;   <- 0xFFF3AA7F (sub_FFF3AA45) [Code_Near_Jump]
; Callees (8):
;   -> 0xFFF4CB2B (sub_FFF4CB2B) [Code_Near_Call]
;   -> 0xFFF4D633 (sub_FFF4D633) [Code_Near_Call]
;   -> 0xFFF39E46 (sub_FFF39E46) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF39EDF (sub_FFF39EDF) [Code_Near_Call]
;   -> 0xFFF39EE5 (sub_FFF39EE5) [Code_Near_Call]
; ============================================================================

sub_FFF39D9D:
  ; XREF IN: 0xFFF39BDB(Code_Near_Call), 0xFFF39BF6(Code_Near_Call), 0xFFF39CCC(Code_Near_Call), 0xFFF39CEE(Code_Near_Call), 0xFFF39D8F(Code_Near_Call), 0xFFF39D9A(Code_Near_Jump), 0xFFF3AA42(Code_Near_Jump), 0xFFF3AA7F(Code_Near_Jump)
  FFF39D9D  7EA6              push.l  r6
  FFF39D9F  5B16              movu.b  r1, r6
  FFF39DA1  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39DA7  EF63              mov.l   r6, r3
  FFF39DA9  F55732            btst    #7, 32h[r5].b
  FFF39DAC  2130              bne.b   loc_FFF39DDC  ; XREF OUT: 0xFFF39DDC:loc_FFF39DDC
  FFF39DAE  6133              cmp     #3, r3
  FFF39DB0  210C              bne.b   loc_FFF39DBC  ; XREF OUT: 0xFFF39DBC:loc_FFF39DBC
  FFF39DB2  6601              mov.l   #0, r1
  FFF39DB4  05772D01          bsr.a   sub_FFF4CB2B  ; XREF OUT: 0xFFF4CB2B:sub_FFF4CB2B
  FFF39DB8  057B3801          bsr.a   sub_FFF4D633  ; XREF OUT: 0xFFF4D633:sub_FFF4D633
loc_FFF39DBC:
  ; XREF IN: 0xFFF39DB0(Code_Near_Jump)
  FFF39DBC  EF61              mov.l   r6, r1
  FFF39DBE  398800            bsr.w   sub_FFF39E46  ; XREF OUT: 0xFFF39E46:sub_FFF39E46
  FFF39DC1  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39DC7  EF16              mov.l   r1, r6
  FFF39DC9  F55732            btst    #7, 32h[r5].b
  FFF39DCC  2027              beq.b   loc_FFF39DF3  ; XREF OUT: 0xFFF39DF3:loc_FFF39DF3
  FFF39DCE  059DC402          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF39DD2  05A15303          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF39DD6  0520EB02          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF39DDA  2E19              bra.b   loc_FFF39DF3  ; XREF OUT: 0xFFF39DF3:loc_FFF39DF3
loc_FFF39DDC:
  ; XREF IN: 0xFFF39DAC(Code_Near_Jump)
  FFF39DDC  595432            movu.b  32h[r5], r4
  FFF39DDF  6433              and     #3, r3
  FFF39DE1  6D94              shll    #19h, r4
  FFF39DE3  69C4              shlr    #1Ch, r4
  FFF39DE5  6434              and     #3, r4
  FFF39DE7  4734              cmp     r3, r4
  FFF39DE9  1D                bne.s   loc_FFF39DEE  ; XREF OUT: 0xFFF39DEE:loc_FFF39DEE
  FFF39DEA  39F500            bsr.w   sub_FFF39EDF  ; XREF OUT: 0xFFF39EDF:sub_FFF39EDF
  FFF39DED  0C                bra.s   loc_FFF39DF1  ; XREF OUT: 0xFFF39DF1:loc_FFF39DF1
loc_FFF39DEE:
  ; XREF IN: 0xFFF39DE9(Code_Near_Jump)
  FFF39DEE  39F700            bsr.w   sub_FFF39EE5  ; XREF OUT: 0xFFF39EE5:sub_FFF39EE5
loc_FFF39DF1:
  ; XREF IN: 0xFFF39DED(Code_Near_Jump)
  FFF39DF1  EF16              mov.l   r1, r6
loc_FFF39DF3:
  ; XREF IN: 0xFFF39DCC(Code_Near_Jump), 0xFFF39DDA(Code_Near_Jump)
  FFF39DF3  EF61              mov.l   r6, r1
  FFF39DF5  3F6601            rtsd    #4, r6-r6
