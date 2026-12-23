; ============================================================================
; Function: sub_21EC4
; Address:  0x00021EC4 - 0x00021FE4 (size=288 bytes, chunks=1)
; Callers (1):
;   <- 0x000220A9 (sub_21FE4) [Code_Near_Call]
; ============================================================================

sub_21EC4:
  ; XREF IN: 0x000220A9(Code_Near_Call)
  00021EC4  3876              psh     T3, T2
  00021EC6  50D5              pshboth XAR5
  00021EC8  50E5              pshboth XAR6
  00021ECA  50F5              pshboth XAR7
  00021ECC  A31D              mov     *(AR0+T0B), AC3
  00021ECE  760CCD98          mov     #0CCDh, AR1
  00021ED2  2391              || mov AR1, AC1
  00021ED4  A515              mov     *(AR0-T1), T1
  00021ED6  235B              || mov T1, AR3
  00021ED8  A619              mov     +AR0, T2
  00021EDA  A713              mov     *(AR0+T1), T3
  00021EDC  234C              || mov T0, AR4
  00021EDE  A40D0000          mov     *AR0(#0), T0
  00021EE2  AD17              mov     *AR0(T1), AR5
  00021EE4  13B890            || cmp AR3 >= AR1, TC1
  00021EE7  AE1B              mov     -AR0, AR6
  00021EE9  225F              mov     T1, AR7
  00021EEB  046411            bcc     loc_21EFF, TC1  ; XREF OUT: 0x00021EFF:loc_21EFF
  00021EEE  7AB3340A          mov     #-4CCCh << #16, AC0
  00021EF2  100700            sftl    AC0, #0
  00021EF5  22C5              mov     AR4, T1
  00021EF7  5904              || mpy T1, AC0
  00021EF9  794CCC06          mack    T1, #4CCCh, AC0
  00021EFD  440F              mov     hi(AC0), AR7
loc_21EFF:
  ; XREF IN: 0x00021EEB(Code_Near_Jump)
  00021EFF  22C9              mov     AR4, AR1
  00021F01  A11698            mov     mmap(@AC1L), AC1  ; XREF OUT: 0x00000016:MMR_AC1L
  00021F04  2290              mov     AR1, AC0
  00021F06  7A999A2A          mov     #-6666h << #16, AC2
  00021F0A  2710              || sub AC1, AC0
  00021F0C  10A700            sftl    AC2, #0
  00021F0F  104510            sfts    AC0, #16, AC1
  00021F12  23C5              || mov AR4, T1
  00021F14  101500            sfts    AC1, #0, AC0
  00021F17  4793              || bset SATD
  00021F19  4692              bclr    SATD
  00021F1B  3300              || abs AC0
  00021F1D  76199A98          mov     #199Ah, AR1
  00021F21  59A4              || mpy T1, AC2
  00021F23  10A53E            sfts    AC2, #-2
  00021F26  120420            cmp     AC0 < AC2, TC1
  00021F29  3C03              mov     #0, AC3
  00021F2B  9EF4              xccpart !TC1
  00021F2D  4013              add     #1, AC3
  00021F2F  9EE4              xccpart TC1
  00021F31  12B890            cmp     AR3 >= AR1, TC1
  00021F34  046434            bcc     loc_21F6B, TC1  ; XREF OUT: 0x00021F6B:loc_21F6B
  00021F37  12A890            cmp     AR2 >= AR1, TC1
  00021F3A  04642E            bcc     loc_21F6B, TC1  ; XREF OUT: 0x00021F6B:loc_21F6B
  00021F3D  120820            cmp     AC0 >= AC2, TC1
  00021F40  046428            bcc     loc_21F6B, TC1  ; XREF OUT: 0x00021F6B:loc_21F6B
  00021F43  101930            mant    AC1, AC0
  00021F46  7AFAE20A          mov     #-51Eh << #16, AC0
  00021F4A  4504              || mov hi(AC0), T0
  00021F4C  104700            sftl    AC0, #0, AC1
  00021F4F  7AA3D80A          mov     #-5C28h << #16, AC0
  00021F53  23C6              || mov AR4, T2
  00021F55  100700            sftl    AC0, #0
  00021F58  5808              mpy     T2, AC0
  00021F5A  23D5              || mov AR5, T1
  00021F5C  10053B            sfts    AC0, #-5
  00021F5F  5614              mac     AC1, T1, AC0, AC0
  00021F61  767FFFE8          mov     #7FFFh, AR6
  00021F65  550B              || round AC0
  00021F67  4A1D              b       loc_21F88  ; XREF OUT: 0x00021F88:loc_21F88
  00021F69  450D              || mov hi(AC0), AR5
loc_21F6B:
  ; XREF IN: 0x00021F34(Code_Near_Jump), 0x00021F3A(Code_Near_Jump), 0x00021F40(Code_Near_Jump)
  00021F6B  7ACCCC0A          mov     #-3334h << #16, AC0
  00021F6F  100700            sftl    AC0, #0
  00021F72  5800              mpy     T0, AC0
  00021F74  100910            mant    AC0, AC0
  00021F77  2457              add     T1, T3
  00021F79  4404              mov     hi(AC0), T0
  00021F7B  7AE6660A          mov     #-199Ah << #16, AC0
  00021F7F  23E5              || mov AR6, T1
  00021F81  100700            sftl    AC0, #0
  00021F84  5804              mpy     T1, AC0
  00021F86  440E              mov     hi(AC0), AR6
loc_21F88:
  ; XREF IN: 0x00021F67(Code_Near_Jump)
  00021F88  7AE6660A          mov     #-199Ah << #16, AC0
  00021F8C  CF15              mov     AR7, *(AR0-T1)
  00021F8E  110700            || sftl AC0, #0
  00021F91  767C0098          mov     #7C00h, AR1
  00021F95  5361              || mov T2, hi(AC1)
  00021F97  7ACCCC2A          mov     #-3334h << #16, AC2
  00021F9B  10A700            sftl    AC2, #0
  00021F9E  23D5              || mov AR5, T1
  00021FA0  CE1B              mov     AR6, -AR0
  00021FA2  59A4              || mpy T1, AC2
  00021FA4  CD17              mov     AR5, *AR0(T1)
  00021FA6  11A53D            || sfts AC2, #-3
  00021FA9  4663              bset    FRCT
  00021FAB  5900              || mpy T0, AC0
  00021FAD  4693              bset    SATD
  00021FAF  5D0D              || sfts AC0, T3
  00021FB1  79733350          mpyk    #7333h, AC1
  00021FB5  4662              bclr    FRCT
  00021FB7  2501              || add AC0, AC1
  00021FB9  C713              mov     T3, *(AR0+T1)
  00021FBB  2521              || add AC2, AC1
  00021FBD  4416              mov     hi(AC1), T2
  00021FBF  129460            cmp     AR1 < T2, TC1
  00021FC2  760CCD98          mov     #0CCDh, AR1
  00021FC6  9EF4              xccpart !TC1
  00021FC8  4692              bclr    SATD
  00021FCA  2E96              max     AR1, T2
  00021FCC  767C0068          mov     #7C00h, T2
  00021FD0  9EE4              xccpart TC1
  00021FD2  C619              mov     T2, +AR0
  00021FD4  C40D0000          mov     T0, *AR0(#0)
  00021FD8  50F4              popboth XAR7
  00021FDA  50E4              popboth XAR6
  00021FDC  50D4              popboth XAR5
  00021FDE  3A76              pop     T3, T2
  00021FE0  C31D              mov     AC3, *(AR0+T0B)
  00021FE2  4904              || ret
