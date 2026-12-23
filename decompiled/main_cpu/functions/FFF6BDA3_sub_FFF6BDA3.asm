; ============================================================================
; Function: sub_FFF6BDA3
; Address:  0xFFF6BDA3 - 0xFFF6BDEE (size=75 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0FE18 (sub_FFF0FDFC) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF67817 (sub_FFF67817) [Code_Near_Call]
;   -> 0xFFF66158 (sub_FFF66158) [Code_Near_Call]
; ============================================================================

sub_FFF6BDA3:
  ; XREF IN: 0xFFF0FE18(Code_Near_Jump)
  FFF6BDA3  6E67              pushm   r6-r7
  FFF6BDA5  6080              sub     #8, sp
  FFF6BDA7  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF6BDAD  5B17              movu.b  r1, r7
  FFF6BDAF  EF26              mov.l   r2, r6
  FFF6BDB1  F457              btst    #7, [r5].b
  FFF6BDB3  2038              beq.b   loc_FFF6BDEB  ; XREF OUT: 0xFFF6BDEB:loc_FFF6BDEB
  FFF6BDB5  F456              btst    #6, [r5].b
  FFF6BDB7  2134              bne.b   loc_FFF6BDEB  ; XREF OUT: 0xFFF6BDEB:loc_FFF6BDEB
  FFF6BDB9  EF02              mov.l   sp, r2
  FFF6BDBB  710104            add     #8+var_4, sp, r1
  FFF6BDBE  0559BAFF          bsr.a   sub_FFF67817  ; XREF OUT: 0xFFF67817:sub_FFF67817
  FFF6BDC2  A80D              mov.l   8+var_4[sp], r5
  FFF6BDC4  5B64              movu.b  r6, r4
  FFF6BDC6  6845              shlr    #4, r5
  FFF6BDC8  FD748514          div     #14h, r5
  FFF6BDCC  FF3154            mul     r5, r4, r1
  FFF6BDCF  6107              cmp     #0, r7
  FFF6BDD1  1B                bne.s   loc_FFF6BDD4  ; XREF OUT: 0xFFF6BDD4:loc_FFF6BDD4
  FFF6BDD2  7E11              neg     r1
loc_FFF6BDD4:
  ; XREF IN: 0xFFF6BDD1(Code_Near_Jump)
  FFF6BDD4  6101              cmp     #0, r1
  FFF6BDD6  19                bne.s   loc_FFF6BDDF  ; XREF OUT: 0xFFF6BDDF:loc_FFF6BDDF
  FFF6BDD7  FB16FF            mov.l   #-1, r1
  FFF6BDDA  6107              cmp     #0, r7
  FFF6BDDC  13                beq.s   loc_FFF6BDDF  ; XREF OUT: 0xFFF6BDDF:loc_FFF6BDDF
  FFF6BDDD  6611              mov.l   #1, r1
loc_FFF6BDDF:
  ; XREF IN: 0xFFF6BDD6(Code_Near_Jump), 0xFFF6BDDC(Code_Near_Jump)
  FFF6BDDF  0579A3FF          bsr.a   sub_FFF66158  ; XREF OUT: 0xFFF66158:sub_FFF66158
  FFF6BDE3  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF6BDE9  F054              bset    #4, [r5].b
loc_FFF6BDEB:
  ; XREF IN: 0xFFF6BDB3(Code_Near_Jump), 0xFFF6BDB7(Code_Near_Jump)
  FFF6BDEB  3F6704            rtsd    #10h, r6-r7
