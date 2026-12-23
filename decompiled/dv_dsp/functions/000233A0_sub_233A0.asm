; ============================================================================
; Function: sub_233A0
; Address:  0x000233A0 - 0x00023474 (size=212 bytes, chunks=1)
; Callers (1):
;   <- 0x00023625 (sub_23560) [Code_Near_Call]
; ============================================================================

sub_233A0:
  ; XREF IN: 0x00023625(Code_Near_Call)
  000233A0  3876              psh     T3, T2
  000233A2  4EFF              aadd    #-1, SP
  000233A4  E64100            mov     #0, *AR2
  000233A7  E62100            mov     #0, *AR1
  000233AA  8C01              mov     T0, *AR0
  000233AC  84E600            || mov #0, *AR3
  000233AF  A708              mov     ST3_55, T3  ; XREF OUT: 0x00000008:MMR_ST3_55
  000233B1  A60A              mov     @MMR_ST3_55+2, T2  ; XREF OUT: 0x0000000A
  000233B3  041C17            bcc     loc_233CD, AR4 != #0  ; XREF OUT: 0x000233CD:loc_233CD
  000233B6  3C09              mov     #0, AR1
  000233B8  9E87              xccpart T3 == #0
  000233BA  3C00              mov     #0, AC0
  000233BC  9E87              xccpart T3 == #0
  000233BE  6D0700A4          bcc     loc_23466, T3 == #0  ; XREF OUT: 0x00023466:loc_23466
  000233C2  4663              bset    FRCT
  000233C4  C501              mov     T1, *AR0
  000233C6  5361              || mov T2, hi(AC1)
  000233C8  060088            b       loc_23455  ; XREF OUT: 0x00023455:loc_23455
  000233CB  5954              || mpy T1, AC1
loc_233CD:
  ; XREF IN: 0x000233B3(Code_Near_Jump)
  000233CD  04077F            bcc     loc_2344F, T3 == #0  ; XREF OUT: 0x0002344F:loc_2344F
  000233D0  5241              mov     T0, hi(AC1)
  000233D2  2242              mov     T0, AC2
  000233D4  796AAA70          mpyk    #6AAAh, AC1, AC3
  000233D8  10650D            sfts    AC2, #13, AC1
  000233DB  10630F            add     AC2 << #15, AC1
  000233DE  7A99982A          mov     #-6668h << #16, AC2
  000233E2  10A700            sftl    AC2, #0
  000233E5  58A4              mpy     T1, AC2
  000233E7  442C              mov     hi(AC2), AR4
  000233E9  1248C0            cmp     T0 >= AR4, TC1
  000233EC  046417            bcc     loc_23406, TC1  ; XREF OUT: 0x00023406:loc_23406
  000233EF  5252              mov     T1, hi(AC2)
  000233F1  796666A0          mpyk    #6666h, AC2
  000233F5  442C              mov     hi(AC2), AR4
  000233F7  12C840            cmp     AR4 >= T0, TC1
  000233FA  6564              bcc     loc_23406, TC1  ; XREF OUT: 0x00023406:loc_23406
  000233FC  764000C8          mov     #4000h, AR4
  00023400  1244C0            cmp     T0 < AR4, TC1
  00023403  046423            bcc     loc_23429, TC1  ; XREF OUT: 0x00023429:loc_23429
loc_23406:
  ; XREF IN: 0x000233EC(Code_Near_Jump), 0x000233FA(Code_Near_Jump)
  00023406  443A              mov     hi(AC3), AR2
  00023408  12A850            cmp     AR2 >= T1, TC1
  0002340B  046425            bcc     loc_23433, TC1  ; XREF OUT: 0x00023433:loc_23433
  0002340E  441A              mov     hi(AC1), AR2
  00023410  1258A0            cmp     T1 >= AR2, TC1
  00023413  04641D            bcc     loc_23433, TC1  ; XREF OUT: 0x00023433:loc_23433
  00023416  764000A8          mov     #4000h, AR2
  0002341A  1258A0            cmp     T1 >= AR2, TC1
  0002341D  046413            bcc     loc_23433, TC1  ; XREF OUT: 0x00023433:loc_23433
  00023420  5251              mov     T1, hi(AC1)
  00023422  E66101            mov     #1, *AR3
  00023425  4551              || sfts AC1, #1
  00023427  4A08              b       loc_23431  ; XREF OUT: 0x00023431:loc_23431
loc_23429:
  ; XREF IN: 0x00023403(Code_Near_Jump)
  00023429  E64101            mov     #1, *AR2
  0002342C  5351              || mov T1, hi(AC1)
  0002342E  10553F            sfts    AC1, #-1
loc_23431:
  ; XREF IN: 0x00023427(Code_Near_Jump)
  00023431  4415              mov     hi(AC1), T1
loc_23433:
  ; XREF IN: 0x0002340B(Code_Near_Jump), 0x00023413(Code_Near_Jump), 0x0002341D(Code_Near_Jump)
  00023433  5253              mov     T1, hi(AC3)
  00023435  5241              mov     T0, hi(AC1)
  00023437  1A0023            or      #0, AC3, AC2
  0002343A  2612              sub     AC1, AC2
  0002343C  10553F            sfts    AC1, #-1
  0002343F  BE21              mov     hi(AC2), *AR1
  00023441  11B53F            || sfts AC3, #-1, AC2
  00023444  2421              add     AC2, AC1
  00023446  105500            sfts    AC1, #0
  00023449  4763              || bset FRCT
  0002344B  4A06              b       loc_23455  ; XREF OUT: 0x00023455:loc_23455
  0002344D  5958              || mpy T2, AC1
loc_2344F:
  ; XREF IN: 0x000233CD(Code_Near_Jump)
  0002344F  5261              mov     T2, hi(AC1)
  00023451  4763              || bset FRCT
  00023453  5850              mpy     T0, AC1
loc_23455:
  ; XREF IN: 0x000233C8(Code_Near_Jump), 0x0002344B(Code_Near_Jump)
  00023455  10553C            sfts    AC1, #-4
  00023458  2401              add     AC0, AC1
  0002345A  101500            sfts    AC1, #0, AC0
  0002345D  100810            exp     AC0, T1
  00023460  3CF9              mov     #0Fh, AR1
  00023462  5C15              sfts    AC1, T1, AC0
  00023464  2759              || sub T1, AR1
loc_23466:
  ; XREF IN: 0x000233BE(Code_Near_Jump)
  00023466  4E01              aadd    #1, SP
  00023468  7C000F59          sub     #0Fh, AR1, T1
  0002346C  3A76              pop     T3, T2
  0002346E  5C05              sfts    AC0, T1
  00023470  4662              bclr    FRCT
  00023472  4804              ret
