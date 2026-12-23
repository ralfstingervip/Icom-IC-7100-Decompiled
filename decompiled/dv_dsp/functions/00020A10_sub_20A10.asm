; ============================================================================
; Function: sub_20A10
; Address:  0x00020A10 - 0x00020B31 (size=289 bytes, chunks=1)
; Callers (1):
;   <- 0x00020C91 (sub_20B31) [Code_Near_Call]
; Callees (1):
;   -> 0x00019A50 (sub_19A50) [Code_Near_Call]
; ============================================================================

sub_20A10:
  ; XREF IN: 0x00020C91(Code_Near_Call)
  00020A10  2291              mov     AR1, AC1
  00020A12  2250              mov     T1, AC0
  00020A14  2610              sub     AC1, AC0
  00020A16  5241              mov     T0, hi(AC1)
  00020A18  3976              || psh T3, T2
  00020A1A  4EFF              aadd    #-1, SP
  00020A1C  105508            sfts    AC1, #8
  00020A1F  76A60078          mov     #-5A00h, T3
  00020A23  4516              || mov hi(AC1), T2
  00020A25  127860            cmp     T3 >= T2, TC1
  00020A28  11C510            || sfts AC0, #16, AC3
  00020A2B  B201              mov     *AR0 << #16, AC2
  00020A2D  1B0003            || or #0, AC3, AC0
  00020A30  6D6400EB          bcc     loc_20B1F, TC1  ; XREF OUT: 0x00020B1F:loc_20B1F
  00020A34  126450            cmp     T2 < T1, TC1
  00020A37  6D6400E4          bcc     loc_20B1F, TC1  ; XREF OUT: 0x00020B1F:loc_20B1F
  00020A3B  3C85              mov     #8, T1
  00020A3D  12C450            cmp     AR4 < T1, TC1
  00020A40  6D6400D5          bcc     loc_20B19, TC1  ; XREF OUT: 0x00020B19:loc_20B19
  00020A44  7AEC001A          mov     #-1400h << #16, AC1
  00020A48  7E050011          or      #500h, AC1, AC1
  00020A4C  121830            cmp     AC1 >= AC3, TC1
  00020A4F  046414            bcc     loc_20A66, TC1  ; XREF OUT: 0x00020A66:loc_20A66
  00020A52  EC00B8            btst    @0, AR3, TC1
  00020A55  6D6400B6          bcc     loc_20B0F, TC1  ; XREF OUT: 0x00020B0F:loc_20B0F
  00020A59  760800A8          mov     #800h, AR2
  00020A5D  27A9              || sub AR2, AR1
  00020A5F  1294A0            cmp     AR1 < AR2, TC1
  00020A62  6D6400A9          bcc     loc_20B0F, TC1  ; XREF OUT: 0x00020B0F:loc_20B0F
loc_20A66:
  ; XREF IN: 0x00020A4F(Code_Near_Jump)
  00020A66  7AEC001A          mov     #-1400h << #16, AC1
  00020A6A  121400            cmp     AC1 < AC0, TC1
  00020A6D  6D640098          bcc     loc_20B09, TC1  ; XREF OUT: 0x00020B09:loc_20B09
  00020A71  7AE2001A          mov     #-1E00h << #16, AC1
  00020A75  121400            cmp     AC1 < AC0, TC1
  00020A78  04646D            bcc     loc_20AE8, TC1  ; XREF OUT: 0x00020AE8:loc_20AE8
  00020A7B  7AD8001A          mov     #-2800h << #16, AC1
  00020A7F  121400            cmp     AC1 < AC0, TC1
  00020A82  046442            bcc     loc_20AC7, TC1  ; XREF OUT: 0x00020AC7:loc_20AC7
  00020A85  7ACE001A          mov     #-3200h << #16, AC1
  00020A89  121800            cmp     AC1 >= AC0, TC1
  00020A8C  046453            bcc     loc_20AE2, TC1  ; XREF OUT: 0x00020AE2:loc_20AE2
  00020A8F  160119            mov     #11h, BRC0
  00020A92  4A85              rptblocal loc_20A9B  ; XREF OUT: 0x00020A9B:loc_20A9B
  00020A94  3D09              || mov #0, AR1
  00020A96  1801AB            and     #1, AR3, AR2
  00020A99  444B              sfts    AR3, #-1
loc_20A9B:
  ; XREF IN: 0x00020A92(Data_Informational)
  00020A9B  24A9              add     AR2, AR1
  00020A9D  3C2A              mov     #2, AR2
  00020A9F  1298A0            cmp     AR1 >= AR2, TC1
  00020AA2  04743D            bcc     loc_20AE2, !TC1  ; XREF OUT: 0x00020AE2:loc_20AE2
  00020AA5  7A32001A          mov     #3200h << #16, AC1
  00020AA9  2401              add     AC0, AC1
  00020AAB  4419              mov     hi(AC1), AR1
  00020AAD  7AFFFF1A          mov     #-1 << #16, AC1
  00020AB1  2390              || mov AR1, AC0
  00020AB3  7E333611          or      #3336h, AC1, AC1
  00020AB7  6C019A50          call    sub_19A50  ; XREF OUT: 0x00019A50:sub_19A50
  00020ABB  100502            sfts    AC0, #2
  00020ABE  7A3C000A          mov     #3C00h << #16, AC0
  00020AC2  2702              || sub AC0, AC2
  00020AC4  060056            b       loc_20B1D  ; XREF OUT: 0x00020B1D:loc_20B1D
loc_20AC7:
  ; XREF IN: 0x00020A82(Code_Near_Jump)
  00020AC7  7A28001A          mov     #2800h << #16, AC1
  00020ACB  2401              add     AC0, AC1
  00020ACD  4419              mov     hi(AC1), AR1
  00020ACF  7AFFFF1A          mov     #-1 << #16, AC1
  00020AD3  2390              || mov AR1, AC0
  00020AD5  7E333411          or      #3334h, AC1, AC1
  00020AD9  6C019A50          call    sub_19A50  ; XREF OUT: 0x00019A50:sub_19A50
  00020ADD  10053F            sfts    AC0, #-1
  00020AE0  2602              sub     AC0, AC2
loc_20AE2:
  ; XREF IN: 0x00020A8C(Code_Near_Jump), 0x00020AA2(Code_Near_Jump)
  00020AE2  7A1C000A          mov     #1C00h << #16, AC0
  00020AE6  4A35              b       loc_20B1D  ; XREF OUT: 0x00020B1D:loc_20B1D
loc_20AE8:
  ; XREF IN: 0x00020A78(Code_Near_Jump)
  00020AE8  7A1E001A          mov     #1E00h << #16, AC1
  00020AEC  2401              add     AC0, AC1
  00020AEE  4419              mov     hi(AC1), AR1
  00020AF0  7AFFFF1A          mov     #-1 << #16, AC1
  00020AF4  2390              || mov AR1, AC0
  00020AF6  7E333611          or      #3336h, AC1, AC1
  00020AFA  6C019A50          call    sub_19A50  ; XREF OUT: 0x00019A50:sub_19A50
  00020AFE  100500            sfts    AC0, #0
  00020B01  7A18000A          mov     #1800h << #16, AC0
  00020B05  2702              || sub AC0, AC2
  00020B07  4A14              b       loc_20B1D  ; XREF OUT: 0x00020B1D:loc_20B1D
loc_20B09:
  ; XREF IN: 0x00020A6D(Code_Near_Jump)
  00020B09  7A10000A          mov     #1000h << #16, AC0
  00020B0D  4A0E              b       loc_20B1D  ; XREF OUT: 0x00020B1D:loc_20B1D
loc_20B0F:
  ; XREF IN: 0x00020A55(Code_Near_Jump), 0x00020A62(Code_Near_Jump)
  00020B0F  7A09990A          mov     #999h << #16, AC0
  00020B13  7E800000          or      #8000h, AC0, AC0
  00020B17  4A04              b       loc_20B1D  ; XREF OUT: 0x00020B1D:loc_20B1D
loc_20B19:
  ; XREF IN: 0x00020A40(Code_Near_Jump)
  00020B19  7A38000A          mov     #3800h << #16, AC0
loc_20B1D:
  ; XREF IN: 0x00020AC4(Code_Near_Jump), 0x00020AE6(Code_Near_Jump), 0x00020B07(Code_Near_Jump), 0x00020B0D(Code_Near_Jump), 0x00020B17(Code_Near_Jump)
  00020B1D  2602              sub     AC0, AC2
loc_20B1F:
  ; XREF IN: 0x00020A30(Code_Near_Jump), 0x00020A37(Code_Near_Jump)
  00020B1F  BE01              mov     hi(AC2), *AR0
  00020B21  4529              || mov hi(AC2), AR1
  00020B23  3C14              mov     #1, T0
  00020B25  9EC9              xccpart AR1 > #0
  00020B27  4E01              aadd    #1, SP
  00020B29  3A76              pop     T3, T2
  00020B2B  3C04              mov     #0, T0
  00020B2D  9EB9              xccpart AR1 <= #0
  00020B2F  4804              ret
