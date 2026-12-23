; ============================================================================
; Function: sub_2682F
; Address:  0x0002682F - 0x00026916 (size=231 bytes, chunks=1)
; Callers (1):
;   <- 0x000269AC (sub_26916) [Code_Near_Call]
; Callees (1):
;   -> 0x00024538 (sub_24538) [Code_Near_Call]
; ============================================================================

sub_2682F:
  ; XREF IN: 0x000269AC(Code_Near_Call)
  0002682F  5066              psh     T2
  00026831  50D5              pshboth XAR5
  00026833  50F5              pshboth XAR7
  00026835  EC21FE            amar    *AR1, XAR7
  00026838  EC01DE            amar    *AR0, XAR5
  0002683B  170119            || mov #11h, BRC0
  0002683E  ECE1BE            amar    *AR7, XAR3
  00026841  2356              || mov T1, T2
  00026843  C4B5              mov     T0, *AR5(short(#2))
  00026845  3D09              || mov #0, AR1
  00026847  E6AD000008        mov     #0, *AR5(#8)
  0002684C  E6B700            mov     #0, *AR5(short(#3))
  0002684F  4B83              || rptblocal loc_26854  ; XREF OUT: 0x00026854:loc_26854
  00026851  D66399            add     *AR3+, AR1
loc_26854:
  ; XREF IN: 0x0002684F(Data_Informational)
  00026854  C9B7              mov     AR1, *AR5(short(#3))
  00026856  76003048          mov     #30h, T0
  0002685A  5390              || mov AR1, hi(AC0)
  0002685C  6C024538          call    sub_24538  ; XREF OUT: 0x00024538:sub_24538
  00026860  7AA3D80A          mov     #-5C28h << #16, AC0
  00026864  2305              || mov AC0, T1
  00026866  100700            sftl    AC0, #0
  00026869  7AFD701A          mov     #-290h << #16, AC1
  0002686D  5904              || mpy T1, AC0
  0002686F  105700            sftl    AC1, #0
  00026872  10053A            sfts    AC0, #-6
  00026875  3D29              || mov #2, AR1
  00026877  D2A101            macm    *AR5, AC1, AC0
  0002687A  136890            || cmp T2 >= AR1, TC1
  0002687D  440A              mov     hi(AC0), AR2
  0002687F  CAA1              mov     AR2, *AR5
  00026881  046430            bcc     loc_268B4, TC1  ; XREF OUT: 0x000268B4:loc_268B4
  00026884  A9E1              mov     *AR7, AR1
  00026886  3D4B              || mov #4, AR3
  00026888  1298B0            cmp     AR1 >= AR3, TC1
  0002688B  046410            bcc     loc_2689E, TC1  ; XREF OUT: 0x0002689E:loc_2689E
  0002688E  3C2B              mov     #2, AR3
  00026890  1294B0            cmp     AR1 < AR3, TC1
  00026893  67E4              bcc     loc_268A4, TC1  ; XREF OUT: 0x000268A4:loc_268A4
  00026895  A9BB              mov     *AR5(short(#5)), AR1
  00026897  ABB7              mov     *AR5(short(#3)), AR3
  00026899  12B490            cmp     AR3 < AR1, TC1
  0002689C  6364              bcc     loc_268A4, TC1  ; XREF OUT: 0x000268A4:loc_268A4
loc_2689E:
  ; XREF IN: 0x0002688B(Code_Near_Jump)
  0002689E  F5AD00010008      or      #1, *AR5(#8)
loc_268A4:
  ; XREF IN: 0x00026893(Code_Near_Jump), 0x0002689C(Code_Near_Jump)
  000268A4  B0BB              mov     *AR5(short(#5)) << #16, AC0
  000268A6  79014800          mpyk    #148h, AC0
  000268AA  10450F            sfts    AC0, #15, AC1
  000268AD  7A03D70A          mov     #3D7h << #16, AC0
  000268B1  060047            b       loc_268FB  ; XREF OUT: 0x000268FB:loc_268FB
loc_268B4:
  ; XREF IN: 0x00026881(Code_Near_Jump)
  000268B4  A9E1              mov     *AR7, AR1
  000268B6  3D2B              || mov #2, AR3
  000268B8  1294B0            cmp     AR1 < AR3, TC1
  000268BB  04642E            bcc     loc_268EC, TC1  ; XREF OUT: 0x000268EC:loc_268EC
  000268BE  3C10              mov     #1, AC0
  000268C0  A9B9              mov     *AR5(short(#4)), AR1
  000268C2  5D09              || sfts AC0, T2
  000268C4  7C000150          sub     #1, AC0, T1
  000268C8  5290              mov     AR1, hi(AC0)
  000268CA  5804              mpy     T1, AC0
  000268CC  104510            sfts    AC0, #16, AC1
  000268CF  5814              mpy     T1, AC1, AC0
  000268D1  ACB5              mov     *AR5(short(#2)), AR4
  000268D3  230B              || mov AC0, AR3
  000268D5  12C4B0            cmp     AR4 < AR3, TC1
  000268D8  046413            bcc     loc_268EE, TC1  ; XREF OUT: 0x000268EE:loc_268EE
  000268DB  ABBB              mov     *AR5(short(#5)), AR3
  000268DD  ACB7              mov     *AR5(short(#3)), AR4
  000268DF  12C4B0            cmp     AR4 < AR3, TC1
  000268E2  9674              xcc     !TC1
  000268E4  F5AD00010008      or      #1, *AR5(#8)
  000268EA  4A02              b       loc_268EE  ; XREF OUT: 0x000268EE:loc_268EE
loc_268EC:
  ; XREF IN: 0x000268BB(Code_Near_Jump)
  000268EC  A9B9              mov     *AR5(short(#4)), AR1
loc_268EE:
  ; XREF IN: 0x000268D8(Code_Near_Jump), 0x000268EA(Code_Near_Jump)
  000268EE  5290              mov     AR1, hi(AC0)
  000268F0  79014800          mpyk    #148h, AC0
  000268F4  10450F            sfts    AC0, #15, AC1
  000268F7  7A06660A          mov     #666h << #16, AC0
loc_268FB:
  ; XREF IN: 0x000268B1(Code_Near_Jump)
  000268FB  2410              add     AC1, AC0
  000268FD  4409              mov     hi(AC0), AR1
  000268FF  1298A0            cmp     AR1 >= AR2, TC1
  00026902  4449              sfts    AR1, #-1
  00026904  C9B3              mov     AR1, *AR5(short(#1))
  00026906  9674              xcc     !TC1
  00026908  F5AD00030008      or      #3, *AR5(#8)
  0002690E  50F4              popboth XAR7
  00026910  50D4              popboth XAR5
  00026912  5062              pop     T2
  00026914  4804              ret
