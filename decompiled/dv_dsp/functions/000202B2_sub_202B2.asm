; ============================================================================
; Function: sub_202B2
; Address:  0x000202B2 - 0x0002036D (size=187 bytes, chunks=1)
; Callers (1):
;   <- 0x000207D7 (sub_20500) [Code_Near_Call]
; Callees (2):
;   -> 0x00023F6F (sub_23F6F) [Code_Near_Call]
;   -> 0x000241D2 (sub_241D2) [Code_Near_Call]
; ============================================================================

sub_202B2:
  ; XREF IN: 0x000207D7(Code_Near_Call)
  000202B2  3876              psh     T3, T2
  000202B4  50D5              pshboth XAR5
  000202B6  50E5              pshboth XAR6
  000202B8  EC21EE            amar    *AR1, XAR6
  000202BB  51F5              || pshboth XAR7
  000202BD  4EF2              aadd    #-0Eh, SP
  000202BF  A934              mov     BRC0, AR1  ; XREF OUT: 0x00000034:MMR_BRC0
  000202C1  C910              mov     AR1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  000202C3  EC41FE            amar    *AR2, XAR7
  000202C6  A932              mov     BK03, AR1  ; XREF OUT: 0x00000032:MMR_BK03
  000202C8  EB0CB5            mov     XAR3, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  000202CB  EC01DE            amar    *AR0, XAR5
  000202CE  C912              mov     AR1, AC0H  ; XREF OUT: 0x00000012:MMR_AC0H
  000202D0  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  000202D3  A92E              mov     AR7, AR1  ; XREF OUT: 0x0000002E:MMR_AR7
  000202D5  ED28BF            mov     dbl(AR4), XAR3  ; XREF OUT: 0x00000028:MMR_AR4
  000202D8  C504              mov     T1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  000202DA  C406              mov     T0, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  000202DC  C914              mov     AR1, AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  000202DE  EB08C5            mov     XAR4, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  000202E1  A630              mov     SP, T2  ; XREF OUT: 0x00000030:word_30
  000202E3  A92C              mov     AR6, AR1  ; XREF OUT: 0x0000002C:MMR_AR6
  000202E5  EB18B5            mov     XAR3, dbl(AC1H)  ; XREF OUT: 0x00000018:MMR_AC1H
  000202E8  C916              mov     AR1, AC1L  ; XREF OUT: 0x00000016:MMR_AC1L
  000202EA  A914              mov     AC0G, AR1  ; XREF OUT: 0x00000014:MMR_AC0G
  000202EC  2398              || mov AR1, AR0
  000202EE  6C023F6F          call    sub_23F6F  ; XREF OUT: 0x00023F6F:sub_23F6F
  000202F2  ED08BF            mov     dbl(ST3_55), XAR3  ; XREF OUT: 0x00000008:MMR_ST3_55
  000202F5  2247              mov     T0, T3
  000202F7  C761              mov     T3, *AR3
  000202F9  ED18BF            mov     dbl(AC1H), XAR3  ; XREF OUT: 0x00000018:MMR_AC1H
  000202FC  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  000202FE  C961              mov     AR1, *AR3
  00020300  A806              mov     ST1_55, AR0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00020302  A514              mov     AC0G, T1  ; XREF OUT: 0x00000014:MMR_AC0G
  00020304  A416              mov     AC1L, T0  ; XREF OUT: 0x00000016:MMR_AC1L
  00020306  EC02AE            amar    IFR0, XAR2  ; XREF OUT: 0x00000002:MMR_IFR0
  00020309  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002030B  6C023F6F          call    sub_23F6F  ; XREF OUT: 0x00023F6F:sub_23F6F
  0002030F  A910              mov     AC0L, AR1  ; XREF OUT: 0x00000010:MMR_AC0L
  00020311  3D6B              || mov #6, AR3
  00020313  AA00              mov     IER0, AR2  ; XREF OUT: 0x00000000:MMR_IER0
  00020315  9E57              || xcc T3 >= #0
  00020317  1298B0            cmp     AR1 >= AR3, TC1
  0002031A  2274              mov     T3, T0
  0002031C  9ED7              xccpart T3 >= #0
  0002031E  AA02              mov     IFR0, AR2  ; XREF OUT: 0x00000002:MMR_IFR0
  00020320  9E27              || xcc T3 < #0
  00020322  04643C            bcc     loc_20361, TC1  ; XREF OUT: 0x00020361:loc_20361
  00020325  5240              mov     T0, hi(AC0)
  00020327  4763              || bset FRCT
  00020329  5808              mpy     T2, AC0
  0002032B  D612AA            add     AC0H, AR2  ; XREF OUT: 0x00000012:MMR_AC0H
  0002032E  1B0010            || or #0, AC0, AC1
  00020331  101830            exp     AC1, T3
  00020334  267A              sub     T3, AR2
  00020336  22A9              mov     AR2, AR1
  00020338  CA02              mov     AR2, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0002033A  8AA304A5          mov     *AR5, T0
  0002033E  5C0D              sfts    AC0, T3
  00020340  4762              || bclr FRCT
  00020342  ECC1AE            amar    *AR6, XAR2
  00020345  4508              || mov hi(AC0), AR0
  00020347  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  0002034B  ED0CBF            mov     dbl(ST0), XAR3  ; XREF OUT: 0x0000000C:dword_C
  0002034E  A912              mov     AC0H, AR1  ; XREF OUT: 0x00000012:MMR_AC0H
  00020350  ED0CAF            mov     dbl(ST0), XAR2  ; XREF OUT: 0x0000000C:dword_C
  00020353  8AE2              mov     *AR7, T0
  00020355  84C4              || mov T0, *AR5
  00020357  A561              mov     *AR3, T1
  00020359  2368              || mov T2, AR0
  0002035B  6C0241D2          call    sub_241D2  ; XREF OUT: 0x000241D2:sub_241D2
  0002035F  C4E1              mov     T0, *AR7
loc_20361:
  ; XREF IN: 0x00020322(Code_Near_Jump)
  00020361  4E0E              aadd    #0Eh, SP
  00020363  50F4              popboth XAR7
  00020365  50E4              popboth XAR6
  00020367  50D4              popboth XAR5
  00020369  3A76              pop     T3, T2
  0002036B  4804              ret
