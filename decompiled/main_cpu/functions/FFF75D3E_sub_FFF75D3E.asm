; ============================================================================
; Function: sub_FFF75D3E
; Address:  0xFFF75D3E - 0xFFF75DEC (size=174 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF76521 (sub_FFF7644F) [Code_Near_Call]
; ============================================================================

sub_FFF75D3E:
  ; XREF IN: 0xFFF76521(Code_Near_Call)
  FFF75D3E  6E67              pushm   r6-r7
  FFF75D40  AA1D              mov.l   24h[r1], r5
  FFF75D42  EF37              mov.l   r3, r7
  FFF75D44  A91B              mov.l   14h[r1], r3
  FFF75D46  6C15              shll    #1, r5
  FFF75D48  4B53              add     r5, r3
  FFF75D4A  5815              movu.b  [r1], r5
  FFF75D4C  EF26              mov.l   r2, r6
  FFF75D4E  EF1F              mov.l   r1, r15
  FFF75D50  A89A              mov.l   0Ch[r1], r2
  FFF75D52  6115              cmp     #1, r5
  FFF75D54  15                beq.s   loc_FFF75D59  ; XREF OUT: 0xFFF75D59:loc_FFF75D59
  FFF75D55  6125              cmp     #2, r5
  FFF75D57  2115              bne.b   loc_FFF75D6C  ; XREF OUT: 0xFFF75D6C:loc_FFF75D6C
loc_FFF75D59:
  ; XREF IN: 0xFFF75D54(Code_Near_Jump)
  FFF75D59  EDF504            mov.l   10h[r15], r5
  FFF75D5C  6611              mov.l   #1, r1
  FFF75D5E  6C55              shll    #5, r5
  FFF75D60  FD6241            shll    r4, r1
  FFF75D63  4B15              add     r1, r5
  FFF75D65  6015              sub     #1, r5
  FFF75D67  FD6045            shlr    r4, r5
  FFF75D6A  4B53              add     r5, r3
loc_FFF75D6C:
  ; XREF IN: 0xFFF75D57(Code_Near_Jump)
  FFF75D6C  EDF508            mov.l   20h[r15], r5
  FFF75D6F  6025              sub     #2, r5
  FFF75D71  4F25              mul     r2, r5
  FFF75D73  4B35              add     r3, r5
  FFF75D75  4356              sub     r5, r6
  FFF75D77  E7F60B            mov.l   r6, 2Ch[r15]
  FFF75D7A  EDF406            mov.l   18h[r15], r4
  FFF75D7D  6104              cmp     #0, r4
  FFF75D7F  1B                bne.s   loc_FFF75D82  ; XREF OUT: 0xFFF75D82:loc_FFF75D82
  FFF75D80  EF24              mov.l   r2, r4
loc_FFF75D82:
  ; XREF IN: 0xFFF75D7F(Code_Near_Jump)
  FFF75D82  EDF507            mov.l   1Ch[r15], r5
  FFF75D85  7C15              btst    #1, r5
  FFF75D87  13                beq.s   loc_FFF75D8A  ; XREF OUT: 0xFFF75D8A:loc_FFF75D8A
  FFF75D88  4B73              add     r7, r3
loc_FFF75D8A:
  ; XREF IN: 0xFFF75D87(Code_Near_Jump)
  FFF75D8A  EF35              mov.l   r3, r5
  FFF75D8C  FC2745            divu    r4, r5
  FFF75D8F  4F45              mul     r4, r5
  FFF75D91  FF0153            sub     r5, r3, r1
  FFF75D94  2048              beq.b   loc_FFF75DDC  ; XREF OUT: 0xFFF75DDC:loc_FFF75DDC
  FFF75D96  FF0614            sub     r1, r4, r6
  FFF75D99  E7F60C            mov.l   r6, 30h[r15]
  FFF75D9C  EDF40B            mov.l   2Ch[r15], r4
  FFF75D9F  4764              cmp     r6, r4
  FFF75DA1  2223              bgeu.b  loc_FFF75DC4  ; XREF OUT: 0xFFF75DC4:loc_FFF75DC4
  FFF75DA3  FF0546            sub     r4, r6, r5
  FFF75DA6  4B25              add     r2, r5
  FFF75DA8  6015              sub     #1, r5
  FFF75DAA  FC2725            divu    r2, r5
  FFF75DAD  EDF408            mov.l   20h[r15], r4
  FFF75DB0  4754              cmp     r5, r4
  FFF75DB2  2333              bltu.b  loc_FFF75DE5  ; XREF OUT: 0xFFF75DE5:loc_FFF75DE5
  FFF75DB4  4354              sub     r5, r4
  FFF75DB6  E7F408            mov.l   r4, 20h[r15]
  FFF75DB9  EDF40B            mov.l   2Ch[r15], r4
  FFF75DBC  FF3352            mul     r5, r2, r3
  FFF75DBF  4B34              add     r3, r4
  FFF75DC1  E7F40B            mov.l   r4, 2Ch[r15]
loc_FFF75DC4:
  ; XREF IN: 0xFFF75DA1(Code_Near_Jump)
  FFF75DC4  EDF507            mov.l   1Ch[r15], r5
  FFF75DC7  7C15              btst    #1, r5
  FFF75DC9  2117              bne.b   loc_FFF75DE0  ; XREF OUT: 0xFFF75DE0:loc_FFF75DE0
  FFF75DCB  EDF50B            mov.l   2Ch[r15], r5
  FFF75DCE  4365              sub     r6, r5
  FFF75DD0  E7F50B            mov.l   r5, 2Ch[r15]
  FFF75DD3  EDF505            mov.l   14h[r15], r5
  FFF75DD6  4B65              add     r6, r5
  FFF75DD8  E7F505            mov.l   r5, 14h[r15]
  FFF75DDB  0D                bra.s   loc_FFF75DE0  ; XREF OUT: 0xFFF75DE0:loc_FFF75DE0
loc_FFF75DDC:
  ; XREF IN: 0xFFF75D94(Code_Near_Jump)
  FFF75DDC  F9F60C00          mov.l   #0, 30h[r15]
loc_FFF75DE0:
  ; XREF IN: 0xFFF75DC9(Code_Near_Jump), 0xFFF75DDB(Code_Near_Jump)
  FFF75DE0  6601              mov.l   #0, r1
  FFF75DE2  3F6702            rtsd    #8, r6-r7
loc_FFF75DE5:
  ; XREF IN: 0xFFF75DB2(Code_Near_Jump)
  FFF75DE5  FB1AEAB9          mov.l   #-4616h, r1
  FFF75DE9  3F6702            rtsd    #8, r6-r7
