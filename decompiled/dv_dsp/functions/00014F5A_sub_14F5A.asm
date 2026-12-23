; ============================================================================
; Function: sub_14F5A
; Address:  0x00014F5A - 0x00015006 (size=172 bytes, chunks=1)
; Callers (1):
;   <- 0x0001518A (sub_15091) [Code_Near_Call]
; ============================================================================

sub_14F5A:
  ; XREF IN: 0x0001518A(Code_Near_Call)
  00014F5A  4EFD              aadd    #-3, SP
  00014F5C  A53100496B        mov     *(#word_92D6), T1  ; XREF OUT: 0x000092D6:word_92D6
  00014F61  7A00000A          mov     #0 << #16, AC0
  00014F65  7DFFFF15          and     #0FFFFh, T1, AC1
  00014F69  7E47EE00          or      #47EEh, AC0, AC0
  00014F6D  2410              add     AC1, AC0
  00014F6F  900A              mov     AC0, XAR2
  00014F71  EC31BE005253      amar    *(#word_A4A6), XAR3  ; XREF OUT: 0x0000A4A6:word_A4A6
  00014F77  A041              mov     *AR2, AC0
  00014F79  100536            sfts    AC0, #-10
  00014F7C  7DFFFF25          and     #0FFFFh, T1, AC2
  00014F80  230C              || mov AC0, AR4
  00014F82  D7619C            sub     *AR3, AR4, AR1
  00014F85  160129            mov     #12h, BRC0
  00014F88  4A92              rptblocal loc_14F9E  ; XREF OUT: 0x00014F9E:loc_14F9E
  00014F8A  3D01              || mov #0, AC1
  00014F8C  A041              mov     *AR2, AC0
  00014F8E  100536            sfts    AC0, #-10
  00014F91  D76350            sub     *AR3+, AC0, T1
  00014F94  5250              mov     T1, hi(AC0)
  00014F96  4405              mov     hi(AC0), T1
  00014F98  2695              sub     AR1, T1
  00014F9A  5250              mov     T1, hi(AC0)
  00014F9C  5440              addv    AC0, AC1
loc_14F9E:
  ; XREF IN: 0x00014F88(Data_Informational)
  00014F9E  140AA4            aadd    #0Ah, AR2
  00014FA1  C100              mov     AC1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00014FA3  D7319C005240      sub     *(#word_A480), AR4, AR1  ; XREF OUT: 0x0000A480:word_A480
  00014FA9  76270FB8          mov     #270Fh, AR3
  00014FAD  AA31004977        mov     *(#word_92EE), AR2  ; XREF OUT: 0x000092EE:word_92EE
  00014FB2  12A4B4            cmpu    AR2 < AR3, TC1
  00014FB5  21                || nop
  00014FB6  FB02270F          mov     #270Fh, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00014FBA  9E74              || xcc !TC1
  00014FBC  904B              mov     XSP, XAR3
  00014FBE  9EF4              xccpart !TC1
  00014FC0  047436            bcc     loc_14FF9, !TC1  ; XREF OUT: 0x00014FF9:loc_14FF9
  00014FC3  7A00000A          mov     #0 << #16, AC0
  00014FC7  7B000E12          add     #0Eh, AC2, AC1
  00014FCB  7E47E000          or      #47E0h, AC0, AC0
  00014FCF  2410              add     AC1, AC0
  00014FD1  900A              mov     AC0, XAR2
  00014FD3  EC31BE005240      amar    *(#word_A480), XAR3  ; XREF OUT: 0x0000A480:word_A480
  00014FD9  160129            mov     #12h, BRC0
  00014FDC  4A92              rptblocal loc_14FF2  ; XREF OUT: 0x00014FF2:loc_14FF2
  00014FDE  3D01              || mov #0, AC1
  00014FE0  A041              mov     *AR2, AC0
  00014FE2  100536            sfts    AC0, #-10
  00014FE5  D763C0            sub     *AR3+, AC0, AR4
  00014FE8  52C0              mov     AR4, hi(AC0)
  00014FEA  440C              mov     hi(AC0), AR4
  00014FEC  269C              sub     AR1, AR4
  00014FEE  52C0              mov     AR4, hi(AC0)
  00014FF0  5440              addv    AC0, AC1
loc_14FF2:
  ; XREF IN: 0x00014FDC(Data_Informational)
  00014FF2  140AA4            aadd    #0Ah, AR2
  00014FF5  C102              mov     AC1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00014FF7  904B              mov     XSP, XAR3
loc_14FF9:
  ; XREF IN: 0x00014FC0(Code_Near_Jump)
  00014FF9  9080              mov     XAR0, AC0
  00014FFB  6280              bcc     loc_15002, AC0 == #0  ; XREF OUT: 0x00015002:loc_15002
  00014FFD  4C01              rpt     #1
  00014FFF  806414            mov     *AR3+, *AR0+
loc_15002:
  ; XREF IN: 0x00014FFB(Code_Near_Jump)
  00015002  4E03              aadd    #3, SP
  00015004  4804              ret
