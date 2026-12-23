; ============================================================================
; Function: sub_27B5D
; Address:  0x00027B5D - 0x00027C6E (size=273 bytes, chunks=1)
; Callers (1):
;   <- 0x000276D2 (sub_27573) [Code_Near_Call]
; Callees (1):
;   -> 0x0002410F (sub_2410F) [Code_Near_Call]
; ============================================================================

sub_27B5D:
  ; XREF IN: 0x000276D2(Code_Near_Call)
  00027B5D  3876              psh     T3, T2
  00027B5F  50D5              pshboth XAR5
  00027B61  50E5              pshboth XAR6
  00027B63  50F5              pshboth XAR7
  00027B65  4EF4              aadd    #-0Ch, SP
  00027B67  3C01              mov     #0, AC1
  00027B69  7E800011          or      #8000h, AC1, AC1
  00027B6D  2356              || mov T1, T2
  00027B6F  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00027B72  5360              || mov T2, hi(AC0)
  00027B74  1E4000            mpyk    #40h, AC0
  00027B77  10053D            sfts    AC0, #-3
  00027B7A  EB0408            mov     AC0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027B7D  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027B80  2610              sub     AC1, AC0
  00027B82  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00027B85  2360              || mov T2, AC0
  00027B87  100505            sfts    AC0, #5
  00027B8A  100500            sfts    AC0, #0
  00027B8D  EC21EE            amar    *AR1, XAR6
  00027B90  11053D            || sfts AC0, #-3
  00027B93  EB0C08            mov     AC0, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00027B96  ED0C08            mov     dbl(ST0), AC0  ; XREF OUT: 0x0000000C:dword_C
  00027B99  EB1008            mov     AC0, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  00027B9C  6D3400C0          bcc     loc_27C60, T0 <= #0  ; XREF OUT: 0x00027C60:loc_27C60
  00027BA0  3C09              mov     #0, AR1
  00027BA2  C914              mov     AR1, AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  00027BA4  234D              || mov T0, AR5
  00027BA6  EC01FE            amar    *AR0, XAR7
loc_27BA9:
  ; XREF IN: 0x00027C5C(Code_Near_Jump)
  00027BA9  A408              mov     ST3_55, T0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00027BAB  ECCBBE            amar    *AR6(T0), XAR3
  00027BAE  B073              mov     *AR3(short(#1)) << #16, AC0
  00027BB0  DE6105            sub     *AR3 << #16, AC0
  00027BB3  4762              || bclr FRCT
  00027BB5  B00A              mov     @MMR_ST3_55+2 << #16, AC0  ; XREF OUT: 0x0000000A
  00027BB7  4505              || mov hi(AC0), T1
  00027BB9  100700            sftl    AC0, #0
  00027BBC  5804              mpy     T1, AC0
  00027BBE  DE6104            add     *AR3 << #16, AC0
  00027BC1  3D07              || mov #0, T3
  00027BC3  100930            mant    AC0, AC0
  00027BC6  9F90              xccpart AC0 != #0
  00027BC8  20                nop
  00027BC9  76800048          mov     #-8000h, T0
  00027BCD  9E80              xccpart AC0 == #0
  00027BCF  7B000157          add     #1, T3, T1
  00027BD3  6400              bcc     loc_27BDD, AC0 == #0  ; XREF OUT: 0x00027BDD:loc_27BDD
  00027BD5  3C48              mov     #4, AR0
  00027BD7  4504              || mov hi(AC0), T0
  00027BD9  6C02410F          call    sub_2410F  ; XREF OUT: 0x0002410F:sub_2410F
loc_27BDD:
  ; XREF IN: 0x00027BD3(Code_Near_Jump)
  00027BDD  A510              mov     AC0L, T1  ; XREF OUT: 0x00000010:MMR_AC0L
  00027BDF  5050              sftl    T1, #1
  00027BE1  3C10              mov     #1, AC0
  00027BE3  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  00027BE6  5D45              || sfts AC0, T1, AC1
  00027BE8  2801              and     AC0, AC1
  00027BEA  04013E            bcc     loc_27C2B, AC1 == #0  ; XREF OUT: 0x00027C2B:loc_27C2B
  00027BED  EC31BE02B333      amar    *(#2B333h), XAR3  ; XREF OUT: 0x00056666
  00027BF3  ED0808            mov     dbl(ST3_55), AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00027BF6  90B1              mov     XAR3, AC1
  00027BF8  120410            cmp     AC0 < AC1, TC1
  00027BFB  046426            bcc     loc_27C24, TC1  ; XREF OUT: 0x00027C24:loc_27C24
  00027BFE  EC31BE05E666      amar    *(#5E666h), XAR3  ; XREF OUT: 0x000BCCCC
  00027C04  90B1              mov     XAR3, AC1
  00027C06  120810            cmp     AC0 >= AC1, TC1
  00027C09  04641F            bcc     loc_27C2B, TC1  ; XREF OUT: 0x00027C2B:loc_27C2B
  00027C0C  B014              mov     AC0G << #16, AC0  ; XREF OUT: 0x00000014:MMR_AC0G
  00027C0E  1E0A00            mpyk    #0Ah, AC0
  00027C11  40A0              add     #0Ah, AC0
  00027C13  100510            sfts    AC0, #16
  00027C16  5808              mpy     T2, AC0
  00027C18  10053C            sfts    AC0, #-4
  00027C1B  100510            sfts    AC0, #16
  00027C1E  4763              || bset FRCT
  00027C20  4A05              b       loc_27C29  ; XREF OUT: 0x00027C29:loc_27C29
  00027C22  5900              || mpy T0, AC0
loc_27C24:
  ; XREF IN: 0x00027BFB(Code_Near_Jump)
  00027C24  5240              mov     T0, hi(AC0)
  00027C26  10053F            sfts    AC0, #-1
loc_27C29:
  ; XREF IN: 0x00027C20(Code_Near_Jump)
  00027C29  4404              mov     hi(AC0), T0
loc_27C2B:
  ; XREF IN: 0x00027BEA(Code_Near_Jump), 0x00027C09(Code_Near_Jump)
  00027C2B  4693              bset    SATD
  00027C2D  2341              || mov T0, AC1
  00027C2F  B0E1              mov     *AR7 << #16, AC0
  00027C31  115510            || sfts AC1, #16
  00027C34  2410              add     AC1, AC0
  00027C36  76880098          mov     #-7800h, AR1
  00027C3A  450A              || mov hi(AC0), AR2
  00027C3C  2E9A              max     AR1, AR2
  00027C3E  52A0              mov     AR2, hi(AC0)
  00027C40  BCE3              mov     hi(AC0), *AR7+
  00027C42  ED0408            mov     dbl(ST0_55), AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027C45  ED0800            add     dbl(ST3_55), AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00027C48  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00027C4B  ED0C08            mov     dbl(ST0), AC0  ; XREF OUT: 0x0000000C:dword_C
  00027C4E  431D              || sub #1, AR5
  00027C50  ED1000            add     dbl(AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  00027C53  4792              || bclr SATD
  00027C55  F7140001          add     #1, AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  00027C59  EB1008            mov     AC0, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  00027C5C  6D1DFF49          bcc     loc_27BA9, AR5 != #0  ; XREF OUT: 0x00027BA9:loc_27BA9
loc_27C60:
  ; XREF IN: 0x00027B9C(Code_Near_Jump)
  00027C60  4662              bclr    FRCT
  00027C62  4E0C              aadd    #0Ch, SP
  00027C64  50F4              popboth XAR7
  00027C66  50E4              popboth XAR6
  00027C68  50D4              popboth XAR5
  00027C6A  3A76              pop     T3, T2
  00027C6C  4804              ret
