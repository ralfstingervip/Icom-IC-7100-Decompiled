; ============================================================================
; Function: sub_2B1DC
; Address:  0x0002B1DC - 0x0002B229 (size=77 bytes, chunks=1)
; Callers (1):
;   <- 0x00027D15 (sub_27C6E) [Code_Near_Call]
; ============================================================================

sub_2B1DC:
  ; XREF IN: 0x00027D15(Code_Near_Call)
  0002B1DC  3876              psh     T3, T2
  0002B1DE  EC31BE00C64F      amar    *(#word_18C9E), XAR3  ; XREF OUT: 0x00018C9E:word_18C9E
  0002B1E4  1600E9            mov     #0Eh, BRC0
  0002B1E7  4617              bset    SMUL
  0002B1E9  3C06              mov     #0, T2
  0002B1EB  0E002C            rptb    loc_2B21C  ; XREF OUT: 0x0002B21C:loc_2B21C
  0002B1EE  4763              || bset FRCT
  0002B1F0  ED2308            mov     dbl(*AR1+), AC0
  0002B1F3  040026            bcc     loc_2B21C, AC0 == #0  ; XREF OUT: 0x0002B21C:loc_2B21C
  0002B1F6  B165              mov     *AR3- << #16, AC1
  0002B1F8  235A              || mov T1, AR2
  0002B1FA  100920            mant    AC0, AC0
  0002B1FD  9F90              xccpart AC0 != #0
  0002B1FF  D26350            macmr   *AR3+, AC0, AC1
  0002B202  2556              || add T1, T2
  0002B204  EC0068            btst    @0, T2, TC1
  0002B207  B463              amar    *AR3+
  0002B209  4116              || add #1, T2
  0002B20B  B265              mov     *AR3- << #16, AC2
  0002B20D  4517              || mov hi(AC1), T3
  0002B20F  568D              macr    AC0, T3, AC2, AC2
  0002B211  4546              || sfts T2, #-1
  0002B213  D37562            mpymr   *AR3(short(#2)), AC2
  0002B216  9EE4              xccpart TC1
  0002B218  2646              sub     T0, T2
  0002B21A  5C29              sfts    AC2, T2, AC0
loc_2B21C:
  ; XREF IN: 0x0002B1F3(Code_Near_Jump), 0x0002B1EB(Data_Informational)
  0002B21C  E80301            mov     rnd(hi(AC0)), *AR0+
  0002B21F  3D06              || mov #0, T2
  0002B221  4616              bclr    SMUL
  0002B223  4662              bclr    FRCT
  0002B225  3A76              pop     T3, T2
  0002B227  4804              ret
