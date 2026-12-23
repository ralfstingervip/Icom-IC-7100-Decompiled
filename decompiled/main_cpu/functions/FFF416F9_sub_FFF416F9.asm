; ============================================================================
; Function: sub_FFF416F9
; Address:  0xFFF416F9 - 0xFFF417CD (size=212 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF28D41 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F02 (sub_FFF28ED0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF41F9C (sub_FFF41F9C) [Code_Near_Call]
;   -> 0xFFF4DD34 (sub_FFF4DD34) [Code_Near_Call]
; ============================================================================

sub_FFF416F9:
  ; XREF IN: 0xFFF28D41(Code_Near_Call), 0xFFF28F02(Code_Near_Call)
  FFF416F9  6E67              pushm   r6-r7
  FFF416FB  FB72EAD50000      mov.l   #byte_D5EA, r7  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF41701  B3F9              movu.b  0Fh[r7], r1
  FFF41703  64F1              and     #0Fh, r1
  FFF41705  0574CDFC          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF41709  FB527ADA0000      mov.l   #byte_DA7A, r5  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF4170F  EF16              mov.l   r1, r6
  FFF41711  5C51              movu.w  [r5], r1
  FFF41713  398908            bsr.w   sub_FFF41F9C  ; XREF OUT: 0xFFF41F9C:sub_FFF41F9C
  FFF41716  FB227CDA0000      mov.l   #byte_DA7C, r2  ; XREF OUT: 0x0000DA7C:byte_DA7C
  FFF4171C  D321              mov.w   r1, [r2]
  FFF4171E  6101              cmp     #0, r1
  FFF41720  2156              bne.b   loc_FFF41776  ; XREF OUT: 0xFFF41776:loc_FFF41776
  FFF41722  FB427EDA0000      mov.l   #byte_DA7E, r4  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF41728  5C45              movu.w  [r4], r5
  FFF4172A  6105              cmp     #0, r5
  FFF4172C  204A              beq.b   loc_FFF41776  ; XREF OUT: 0xFFF41776:loc_FFF41776
  FFF4172E  F440              btst    #0, [r4].b
  FFF41730  2146              bne.b   loc_FFF41776  ; XREF OUT: 0xFFF41776:loc_FFF41776
  FFF41732  F444              btst    #4, [r4].b
  FFF41734  200C              beq.b   loc_FFF41740  ; XREF OUT: 0xFFF41740:loc_FFF41740
  FFF41736  FB523AAA0000      mov.l   #byte_AA3A, r5  ; XREF OUT: 0x0000AA3A:byte_AA3A
  FFF4173C  F454              btst    #4, [r5].b
  FFF4173E  2138              bne.b   loc_FFF41776  ; XREF OUT: 0xFFF41776:loc_FFF41776
loc_FFF41740:
  ; XREF IN: 0xFFF41734(Code_Near_Jump)
  FFF41740  F5770E            btst    #7, 0Eh[r7].b
  FFF41743  2133              bne.b   loc_FFF41776  ; XREF OUT: 0xFFF41776:loc_FFF41776
  FFF41745  6146              cmp     #4, r6
  FFF41747  212F              bne.b   loc_FFF41776  ; XREF OUT: 0xFFF41776:loc_FFF41776
  FFF41749  B475              movu.b  10h[r7], r5
  FFF4174B  6D95              shll    #19h, r5
  FFF4174D  69E5              shlr    #1Eh, r5
  FFF4174F  5B53              movu.b  r5, r3
  FFF41751  6133              cmp     #3, r3
  FFF41753  2123              bne.b   loc_FFF41776  ; XREF OUT: 0xFFF41776:loc_FFF41776
  FFF41755  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF4175B  F452              btst    #2, [r5].b
  FFF4175D  2019              beq.b   loc_FFF41776  ; XREF OUT: 0xFFF41776:loc_FFF41776
  FFF4175F  F441              btst    #1, [r4].b
  FFF41761  2115              bne.b   loc_FFF41776  ; XREF OUT: 0xFFF41776:loc_FFF41776
  FFF41763  FB5216DA0000      mov.l   #byte_DA16, r5  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF41769  3C5600            mov.b   #0, 6[r5]
  FFF4176C  FB527CDA0000      mov.l   #byte_DA7C, r5  ; XREF OUT: 0x0000DA7C:byte_DA7C
  FFF41772  F051              bset    #1, [r5].b
  FFF41774  5C21              movu.w  [r2], r1
loc_FFF41776:
  ; XREF IN: 0xFFF41720(Code_Near_Jump), 0xFFF4172C(Code_Near_Jump), 0xFFF41730(Code_Near_Jump), 0xFFF4173E(Code_Near_Jump), 0xFFF41743(Code_Near_Jump), 0xFFF41747(Code_Near_Jump), 0xFFF41753(Code_Near_Jump), 0xFFF4175D(Code_Near_Jump), ... (+1)
  FFF41776  6101              cmp     #0, r1
  FFF41778  2152              bne.b   loc_FFF417CA  ; XREF OUT: 0xFFF417CA:loc_FFF417CA
  FFF4177A  FB427EDA0000      mov.l   #byte_DA7E, r4  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF41780  5C45              movu.w  [r4], r5
  FFF41782  6105              cmp     #0, r5
  FFF41784  2046              beq.b   loc_FFF417CA  ; XREF OUT: 0xFFF417CA:loc_FFF417CA
  FFF41786  FB527EDA0000      mov.l   #byte_DA7E, r5  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF4178C  F450              btst    #0, [r5].b
  FFF4178E  213C              bne.b   loc_FFF417CA  ; XREF OUT: 0xFFF417CA:loc_FFF417CA
  FFF41790  F5770E            btst    #7, 0Eh[r7].b
  FFF41793  2137              bne.b   loc_FFF417CA  ; XREF OUT: 0xFFF417CA:loc_FFF417CA
  FFF41795  6156              cmp     #5, r6
  FFF41797  2133              bne.b   loc_FFF417CA  ; XREF OUT: 0xFFF417CA:loc_FFF417CA
  FFF41799  059BC500          bsr.a   sub_FFF4DD34  ; XREF OUT: 0xFFF4DD34:sub_FFF4DD34
  FFF4179D  6101              cmp     #0, r1
  FFF4179F  2019              beq.b   loc_FFF417B8  ; XREF OUT: 0xFFF417B8:loc_FFF417B8
  FFF417A1  FB427EDA0000      mov.l   #byte_DA7E, r4  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF417A7  F54601            btst    #6, 1[r4].b
  FFF417AA  210E              bne.b   loc_FFF417B8  ; XREF OUT: 0xFFF417B8:loc_FFF417B8
  FFF417AC  FB527CDA0000      mov.l   #byte_DA7C, r5  ; XREF OUT: 0x0000DA7C:byte_DA7C
  FFF417B2  F15301            bset    #3, 1[r5].b
  FFF417B5  3F6702            rtsd    #8, r6-r7
loc_FFF417B8:
  ; XREF IN: 0xFFF4179F(Code_Near_Jump), 0xFFF417AA(Code_Near_Jump)
  FFF417B8  FB527CDA0000      mov.l   #byte_DA7C, r5  ; XREF OUT: 0x0000DA7C:byte_DA7C
  FFF417BE  FB32DEE90000      mov.l   #byte_E9DE, r3  ; XREF OUT: 0x0000E9DE:byte_E9DE
  FFF417C4  F430              btst    #0, [r3].b
  FFF417C6  FCF95201          bmgeu   #6, 1[r5].b
loc_FFF417CA:
  ; XREF IN: 0xFFF41778(Code_Near_Jump), 0xFFF41784(Code_Near_Jump), 0xFFF4178E(Code_Near_Jump), 0xFFF41793(Code_Near_Jump), 0xFFF41797(Code_Near_Jump)
  FFF417CA  3F6702            rtsd    #8, r6-r7
