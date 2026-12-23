; ============================================================================
; Function: sub_11B29
; Address:  0x00011B29 - 0x00011C2A (size=257 bytes, chunks=1)
; ============================================================================

sub_11B29:
  00011B29  5066              psh     T2
  00011B2B  5076              psh     T3
  00011B2D  50D5              pshboth XAR5
  00011B2F  50E5              pshboth XAR6
  00011B31  50F5              pshboth XAR7
  00011B33  F0310064004727    cmp     *(#word_8E4E) == #100, TC1  ; XREF OUT: 0x00008E4E:word_8E4E
  00011B3A  04641F            bcc     loc_11B5C, TC1  ; XREF OUT: 0x00011B5C:loc_11B5C
  00011B3D  EC31BE0045AE      amar    *(#word_8B5C), XAR3  ; XREF OUT: 0x00008B5C:word_8B5C
  00011B43  EC61AE            amar    *AR3, XAR2
  00011B46  B44F00F6          amar    *+AR2(#0F6h)
  00011B4A  90A1              mov     XAR2, AC1
  00011B4C  EC61CE            amar    *AR3, XAR4
  00011B4F  B48F0174          amar    *+AR4(#174h)
  00011B53  EC619E            amar    *AR3, XAR1
  00011B56  B42F0178          amar    *+AR1(#178h)
  00011B5A  4A1C              b       loc_11B78  ; XREF OUT: 0x00011B78:loc_11B78
loc_11B5C:
  ; XREF IN: 0x00011B3A(Code_Near_Jump)
  00011B5C  EC31BE0045AE      amar    *(#word_8B5C), XAR3  ; XREF OUT: 0x00008B5C:word_8B5C
  00011B62  EC61AE            amar    *AR3, XAR2
  00011B65  147BA4            aadd    #7Bh, AR2
  00011B68  90A1              mov     XAR2, AC1
  00011B6A  EC61CE            amar    *AR3, XAR4
  00011B6D  B48F0171          amar    *+AR4(#171h)
  00011B71  EC619E            amar    *AR3, XAR1
  00011B74  B42F0177          amar    *+AR1(#177h)
loc_11B78:
  ; XREF IN: 0x00011B5A(Code_Near_Jump)
  00011B78  1452B4            aadd    #52h, AR3
  00011B7B  901E              mov     AC1, XAR6
  00011B7D  3E18              mov     #-1, AR0
  00011B7F  3C05              mov     #0, T1
  00011B81  3C3A              mov     #3, AR2
  00011B83  3C04              mov     #0, T0
loc_11B85:
  ; XREF IN: 0x00011BCB(Code_Near_Jump)
  00011B85  ECC1DE            amar    *AR6, XAR5
  00011B88  B4A5              amar    *AR5-
  00011B8A  EC61FE            amar    *AR3, XAR7
  00011B8D  170289            || mov #28h, BRC0
  00011B90  B4E5              amar    *AR7-
  00011B92  0F000F            || rptb loc_11BA4  ; XREF OUT: 0x00011BA4:loc_11BA4
  00011B95  A7EF0001          mov     *+AR7(#1), T3
  00011B99  A6AF0001          mov     *+AR5(#1), T2
  00011B9D  126C70            cmp     T2 != T3, TC1
  00011BA0  21                || nop
  00011BA1  04641E            bcc     loc_11BC2, TC1  ; XREF OUT: 0x00011BC2:loc_11BC2
loc_11BA4:
  ; XREF IN: 0x00011B92(Data_Informational)
  00011BA4  20                nop
  00011BA5  126C70            cmp     T2 != T3, TC1
  00011BA8  21                || nop
  00011BA9  046416            bcc     loc_11BC2, TC1  ; XREF OUT: 0x00011BC2:loc_11BC2
  00011BAC  AA21              mov     *AR1, AR2
  00011BAE  12A040            cmp     AR2 == T0, TC1
  00011BB1  21                || nop
  00011BB2  A58B              mov     *AR4(T0), T1
  00011BB4  9E74              || xcc !TC1
  00011BB6  3C08              mov     #0, AR0
  00011BB8  9EF4              xccpart !TC1
  00011BBA  C421              mov     T0, *AR1
  00011BBC  04083C            bcc     loc_11BFB, AR0 == #0  ; XREF OUT: 0x00011BFB:loc_11BFB
  00011BBF  060056            b       loc_11C18  ; XREF OUT: 0x00011C18:loc_11C18
loc_11BC2:
  ; XREF IN: 0x00011BA1(Code_Near_Jump), 0x00011BA9(Code_Near_Jump)
  00011BC2  4014              add     #1, T0
  00011BC4  1244A0            cmp     T0 < AR2, TC1
  00011BC7  21                || nop
  00011BC8  1429E4            aadd    #29h, AR6
  00011BCB  0464B7            bcc     loc_11B85, TC1  ; XREF OUT: 0x00011B85:loc_11B85
  00011BCE  EC81DE            amar    *AR4, XAR5
  00011BD1  160029            mov     #2, BRC0
  00011BD4  0E0004            rptb    loc_11BDD  ; XREF OUT: 0x00011BDD:loc_11BDD
  00011BD7  3D06              || mov #0, T2
  00011BD9  AAA1              mov     *AR5, AR2
  00011BDB  648A              bcc     loc_11BE6, AR2 == #0  ; XREF OUT: 0x00011BE6:loc_11BE6
loc_11BDD:
  ; XREF IN: 0x00011BD4(Data_Informational)
  00011BDD  B4A3              amar    *AR5+
  00011BDF  4116              || add #1, T2
  00011BE1  040817            bcc     loc_11BFB, AR0 == #0  ; XREF OUT: 0x00011BFB:loc_11BFB
  00011BE4  4A32              b       loc_11C18  ; XREF OUT: 0x00011C18:loc_11C18
loc_11BE6:
  ; XREF IN: 0x00011BDB(Code_Near_Jump)
  00011BE6  901A              mov     AC1, XAR2
  00011BE8  5260              mov     T2, hi(AC0)
  00011BEA  1E2900            mpyk    #29h, AC0
  00011BED  2205              mov     AC0, T1
  00011BEF  1450A0            aadd    T1, AR2
  00011BF2  4D28              || rpt #28h
  00011BF4  806514            mov     *AR3+, *AR2+
  00011BF7  C621              mov     T2, *AR1
  00011BF9  3C05              mov     #0, T1
loc_11BFB:
  ; XREF IN: 0x00011BBC(Code_Near_Jump), 0x00011BE1(Code_Near_Jump)
  00011BFB  160029            mov     #2, BRC0
  00011BFE  EC81BE            amar    *AR4, XAR3
  00011C01  4B8E              || rptblocal loc_11C11  ; XREF OUT: 0x00011C11:loc_11C11
  00011C03  AA61              mov     *AR3, AR2
  00011C05  1258A0            cmp     T1 >= AR2, TC1
  00011C08  21                || nop
  00011C09  6364              bcc     loc_11C11, TC1  ; XREF OUT: 0x00011C11:loc_11C11
  00011C0B  620A              bcc     loc_11C11, AR2 == #0  ; XREF OUT: 0x00011C11:loc_11C11
  00011C0D  421A              sub     #1, AR2
  00011C0F  CA61              mov     AR2, *AR3
loc_11C11:
  ; XREF IN: 0x00011C09(Code_Near_Jump), 0x00011C0B(Code_Near_Jump), 0x00011C01(Data_Informational)
  00011C11  B463              amar    *AR3+
  00011C13  A421              mov     *AR1, T0
  00011C15  E68B02            mov     #2, *AR4(T0)
loc_11C18:
  ; XREF IN: 0x00011BBF(Code_Near_Jump), 0x00011BE4(Code_Near_Jump)
  00011C18  E63100004727      mov     #0, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
  00011C1E  50F4              popboth XAR7
  00011C20  50E4              popboth XAR6
  00011C22  50D4              popboth XAR5
  00011C24  5072              pop     T3
  00011C26  5062              pop     T2
  00011C28  4804              ret
