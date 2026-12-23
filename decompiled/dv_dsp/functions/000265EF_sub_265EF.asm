; ============================================================================
; Function: sub_265EF
; Address:  0x000265EF - 0x00026664 (size=117 bytes, chunks=1)
; Callers (2):
;   <- 0x0002368B (sub_23560) [Code_Near_Call]
;   <- 0x0002385A (sub_23560) [Code_Near_Call]
; Callees (2):
;   -> 0x000263DC (sub_263DC) [Code_Near_Call]
;   -> 0x000231C1 (sub_231C1) [Code_Near_Call]
; ============================================================================

sub_265EF:
  ; XREF IN: 0x0002368B(Code_Near_Call), 0x0002385A(Code_Near_Call)
  000265EF  3876              psh     T3, T2
  000265F1  50D5              pshboth XAR5
  000265F3  50E5              pshboth XAR6
  000265F5  50F5              pshboth XAR7
  000265F7  4ED0              aadd    #-30h, SP
  000265F9  EB0095            mov     XAR1, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000265FC  EC01DE            amar    *AR0, XAR5
  000265FF  A970              mov     TRN1, AR1  ; XREF OUT: 0x00000070:MMR_TRN1
  00026601  EB04A5            mov     XAR2, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026604  C45C              mov     T0, DP  ; XREF OUT: 0x0000005C:word_5C
  00026606  C95E              mov     AR1, PDP  ; XREF OUT: 0x0000005E:word_5E
  00026608  EC0C8E            amar    ST0, XAR0  ; XREF OUT: 0x0000000C:dword_C
  0002660B  EC349E            amar    BRC0, XAR1  ; XREF OUT: 0x00000034:MMR_BRC0
  0002660E  EB08B5            mov     XAR3, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026611  AA6E              mov     @MMR_BSAC+2, AR2  ; XREF OUT: 0x0000006E
  00026613  A46C              mov     BSAC, T0  ; XREF OUT: 0x0000006C:MMR_BSAC
  00026615  2357              || mov T1, T3
  00026617  AB5E              mov     PDP, AR3  ; XREF OUT: 0x0000005E:word_5E
  00026619  23C5              || mov AR4, T1
  0002661B  08FDBE            call    sub_263DC  ; XREF OUT: 0x000263DC:sub_263DC
  0002661E  A95E              mov     PDP, AR1  ; XREF OUT: 0x0000005E:word_5E
  00026620  04391F            bcc     loc_26642, AR1 <= #0  ; XREF OUT: 0x00026642:loc_26642
  00026623  EC34FE            amar    BRC0, XAR7  ; XREF OUT: 0x00000034:MMR_BRC0
  00026626  EC0CEE            amar    ST0, XAR6  ; XREF OUT: 0x0000000C:dword_C
  00026629  2296              mov     AR1, T2
loc_2662B:
  ; XREF IN: 0x0002663F(Code_Near_Jump)
  0002662B  A95C              mov     DP, AR1  ; XREF OUT: 0x0000005C:word_5C
  0002662D  ED08AF            mov     dbl(ST3_55), XAR2  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026630  A5E3              mov     *AR7+, T1
  00026632  ECA18E            amar    *AR5, XAR0
  00026635  A4C3              mov     *AR6+, T0
  00026637  237B              || mov T3, AR3
  00026639  6C0231C1          call    sub_231C1  ; XREF OUT: 0x000231C1:sub_231C1
  0002663D  4216              sub     #1, T2
  0002663F  0416E9            bcc     loc_2662B, T2 != #0  ; XREF OUT: 0x0002662B:loc_2662B
loc_26642:
  ; XREF IN: 0x00026620(Code_Near_Jump)
  00026642  A45E              mov     PDP, T0  ; XREF OUT: 0x0000005E:word_5E
  00026644  4214              sub     #1, T0
  00026646  ED00AF            mov     dbl(IER0), XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00026649  EC0CBE            amar    ST0, XAR3  ; XREF OUT: 0x0000000C:dword_C
  0002664C  807D04            mov     *AR3(T0), *AR2
  0002664F  ED04AF            mov     dbl(ST0_55), XAR2  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026652  EC34BE            amar    BRC0, XAR3  ; XREF OUT: 0x00000034:MMR_BRC0
  00026655  807D04            mov     *AR3(T0), *AR2
  00026658  4E30              aadd    #30h, SP
  0002665A  50F4              popboth XAR7
  0002665C  50E4              popboth XAR6
  0002665E  50D4              popboth XAR5
  00026660  3A76              pop     T3, T2
  00026662  4804              ret
