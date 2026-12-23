; ============================================================================
; Function: sub_222F2
; Address:  0x000222F2 - 0x0002236C (size=122 bytes, chunks=1)
; Callers (1):
;   <- 0x0002246B (sub_223F0) [Code_Near_Call]
; ============================================================================

sub_222F2:
  ; XREF IN: 0x0002246B(Code_Near_Call)
  000222F2  EC01AE            amar    *AR0, XAR2
  000222F5  EC01BE            amar    *AR0, XAR3
  000222F8  1700E9            || mov #0Eh, BRC0
  000222FB  141AA4            aadd    #1Ah, AR2
  000222FE  5166              || psh T2
  00022300  141D84            aadd    #1Dh, AR0
  00022303  51D5              || pshboth XAR5
  00022305  4EFF              aadd    #-1, SP
  00022307  141EB4            aadd    #1Eh, AR3
  0002230A  0F0054            || rptb loc_22361  ; XREF OUT: 0x00022361:loc_22361
  0002230D  EC01CE            amar    *AR0, XAR4
  00022310  EC619E            amar    *AR3, XAR1
  00022313  A581              mov     *AR4, T1
  00022315  043422            bcc     loc_2233A, T0 <= #0  ; XREF OUT: 0x0002233A:loc_2233A
  00022318  7C000164          sub     #1, T0, T2
  0002231C  526D              mov     T2, BRC1
  0002231E  B483              amar    *AR4+
  00022320  4B96              || rptblocal loc_22338  ; XREF OUT: 0x00022338:loc_22338
  00022322  A683              mov     *AR4+, T2
  00022324  5F80              || nop_16
  00022326  125460            cmp     T1 < T2, TC1
  00022329  65E4              bcc     loc_22336, TC1  ; XREF OUT: 0x00022336:loc_22336
  0002232B  7AE2A20A          mov     #-1D5Eh << #16, AC0
  0002232F  100700            sftl    AC0, #0
  00022332  5804              mpy     T1, AC0
  00022334  4406              mov     hi(AC0), T2
loc_22336:
  ; XREF IN: 0x00022329(Code_Near_Jump)
  00022336  2265              mov     T2, T1
loc_22338:
  ; XREF IN: 0x00022320(Data_Informational)
  00022338  C523              mov     T1, *AR1+
loc_2233A:
  ; XREF IN: 0x00022315(Code_Near_Jump)
  0002233A  04341E            bcc     loc_2235B, T0 <= #0  ; XREF OUT: 0x0002235B:loc_2235B
  0002233D  7C000154          sub     #1, T0, T1
  00022341  525D              mov     T1, BRC1
  00022343  EC61DE            amar    *AR3, XAR5
  00022346  EC41CE            amar    *AR2, XAR4
  00022349  EC819E            amar    *AR4, XAR1
  0002234C  4B8B              || rptblocal loc_22359  ; XREF OUT: 0x00022359:loc_22359
  0002234E  A583              mov     *AR4+, T1
  00022350  5F80              || nop_16
  00022352  D8A355            sub     T1, *AR5+, T1
  00022355  3C05              mov     #0, T1
  00022357  9EA5              xccpart T1 < #0
loc_22359:
  ; XREF IN: 0x0002234C(Data_Informational)
  00022359  C523              mov     T1, *AR1+
loc_2235B:
  ; XREF IN: 0x0002233A(Code_Near_Jump)
  0002235B  141AB4            aadd    #1Ah, AR3
  0002235E  141AA4            aadd    #1Ah, AR2
loc_22361:
  ; XREF IN: 0x0002230A(Data_Informational)
  00022361  141A84            aadd    #1Ah, AR0
  00022364  4E01              aadd    #1, SP
  00022366  50D4              popboth XAR5
  00022368  5062              pop     T2
  0002236A  4804              ret
