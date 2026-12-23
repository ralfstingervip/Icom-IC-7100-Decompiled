; ============================================================================
; Function: sub_2A751
; Address:  0x0002A751 - 0x0002A796 (size=69 bytes, chunks=1)
; Callees (1):
;   -> 0x0002A734 (sub_2A734) [Code_Near_Call]
; ============================================================================

sub_2A751:
  0002A751  3876              psh     T3, T2
  0002A753  224D              mov     T0, AR5
  0002A755  51D5              || pshboth XAR5
  0002A757  EC21AE            amar    *AR1, XAR2
  0002A75A  76001098          mov     #10h, AR1
  0002A75E  23D0              || mov AR5, AC0
  0002A760  12D490            cmp     AR5 < AR1, TC1
  0002A763  11053C            || sfts AC0, #-4
  0002A766  2207              mov     AC0, T3
  0002A768  046413            bcc     loc_2A77E, TC1  ; XREF OUT: 0x0002A77E:loc_2A77E
  0002A76B  76001058          mov     #10h, T1
  0002A76F  2376              || mov T3, T2
  0002A771  EC41CE            amar    *AR2, XAR4
loc_2A774:
  ; XREF IN: 0x0002A77B(Code_Near_Jump)
  0002A774  A483              mov     *AR4+, T0
  0002A776  08FFBB            call    sub_2A734  ; XREF OUT: 0x0002A734:sub_2A734
  0002A779  4216              sub     #1, T2
  0002A77B  0416F6            bcc     loc_2A774, T2 != #0  ; XREF OUT: 0x0002A774:loc_2A774
loc_2A77E:
  ; XREF IN: 0x0002A768(Code_Near_Jump)
  0002A77E  2270              mov     T3, AC0
  0002A780  100504            sfts    AC0, #4
  0002A783  260D              sub     AC0, AR5
  0002A785  64BD              bcc     loc_2A790, AR5 <= #0  ; XREF OUT: 0x0002A790:loc_2A790
  0002A787  2274              mov     T3, T0
  0002A789  A44B              mov     *AR2(T0), T0
  0002A78B  23D5              || mov AR5, T1
  0002A78D  08FFA4            call    sub_2A734  ; XREF OUT: 0x0002A734:sub_2A734
loc_2A790:
  ; XREF IN: 0x0002A785(Code_Near_Jump)
  0002A790  50D4              popboth XAR5
  0002A792  3A76              pop     T3, T2
  0002A794  4804              ret
