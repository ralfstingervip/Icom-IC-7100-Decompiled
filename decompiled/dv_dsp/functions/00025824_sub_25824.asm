; ============================================================================
; Function: sub_25824
; Address:  0x00025824 - 0x000258FD (size=217 bytes, chunks=1)
; Callers (1):
;   <- 0x0002598E (sub_258FD) [Code_Near_Call]
; Callees (3):
;   -> 0x00028327 (sub_28327) [Code_Near_Call]
;   -> 0x000296D7 (sub_296D7) [Code_Near_Call]
;   -> 0x000241A1 (sub_241A1) [Code_Near_Call]
; ============================================================================

sub_25824:
  ; XREF IN: 0x0002598E(Code_Near_Call)
  00025824  3876              psh     T3, T2
  00025826  50D5              pshboth XAR5
  00025828  50E5              pshboth XAR6
  0002582A  50F5              pshboth XAR7
  0002582C  4EF2              aadd    #-0Eh, SP
  0002582E  76002048          mov     #20h, T0
  00025832  2347              || mov T0, T3
  00025834  EC81DE            amar    *AR4, XAR5
  00025837  EB0485            mov     XAR0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002583A  A628              mov     AR4, T2  ; XREF OUT: 0x00000028:MMR_AR4
  0002583C  EB08A5            mov     XAR2, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002583F  EB0C95            mov     XAR1, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00025842  ECA18E            amar    *AR5, XAR0
  00025845  2754              || sub T1, T0
  00025847  8E108B10B550      mov     XAR3, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  0002584D  6C028327          call    sub_28327  ; XREF OUT: 0x00028327:sub_28327
  00025851  100810            exp     AC0, T1
  00025854  5C05              sfts    AC0, T1
  00025856  BC14              mov     hi(AC0), AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  00025858  345E              neg     T1, AR6
  0002585A  ECA18E            amar    *AR5, XAR0
  0002585D  3D55              || mov #5, T1
  0002585F  76004098          mov     #40h, AR1
  00025863  2374              || mov T3, T0
  00025865  6C0296D7          call    sub_296D7  ; XREF OUT: 0x000296D7:sub_296D7
  00025869  100910            mant    AC0, AC0
  0002586C  BC16              mov     hi(AC0), AC1L  ; XREF OUT: 0x00000016:MMR_AC1L
  0002586E  76199A98          mov     #199Ah, AR1
  00025872  129870            cmp     AR1 >= T3, TC1
  00025875  225F              mov     T1, AR7
  00025877  04645F            bcc     loc_258D9, TC1  ; XREF OUT: 0x000258D9:loc_258D9
  0002587A  ECA18E            amar    *AR5, XAR0
  0002587D  76002048          mov     #20h, T0
  00025881  146080            aadd    T2, AR0
  00025884  2764              || sub T2, T0
  00025886  6C028327          call    sub_28327  ; XREF OUT: 0x00028327:sub_28327
  0002588A  76004098          mov     #40h, AR1
  0002588E  100920            mant    AC0, AC0
  00025891  ECA18E            amar    *AR5, XAR0
  00025894  3D45              || mov #4, T1
  00025896  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00025899  2374              || mov T3, T0
  0002589B  6C0296D7          call    sub_296D7  ; XREF OUT: 0x000296D7:sub_296D7
  0002589F  100910            mant    AC0, AC0
  000258A2  4407              mov     hi(AC0), T3
  000258A4  B014              mov     AC0G << #16, AC0  ; XREF OUT: 0x00000014:MMR_AC0G
  000258A6  450D              || mov hi(AC0), AR5
  000258A8  4663              bset    FRCT
  000258AA  580C              mpy     T3, AC0
  000258AC  B100              mov     IER0 << #16, AC1  ; XREF OUT: 0x00000000:MMR_IER0
  000258AE  100900            mant    AC0, AC0
  000258B1  D31611            mpym    AC1L, AC1  ; XREF OUT: 0x00000016:MMR_AC1L
  000258B4  105930            mant    AC1, AC1
  000258B7  C518              mov     T1, AC1H  ; XREF OUT: 0x00000018:MMR_AC1H
  000258B9  4762              || bclr FRCT
  000258BB  4418              mov     hi(AC1), AR0
  000258BD  24E5              add     AR6, T1
  000258BF  2445              add     T0, T1
  000258C1  2269              mov     T2, AR1
  000258C3  24F9              add     AR7, AR1
  000258C5  4404              mov     hi(AC0), T0
  000258C7  2479              add     T3, AR1
  000258C9  6C0241A1          call    sub_241A1  ; XREF OUT: 0x000241A1:sub_241A1
  000258CD  6504              bcc     loc_258D9, T0 == #0  ; XREF OUT: 0x000258D9:loc_258D9
  000258CF  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  000258D1  AF18              mov     AC1H, AR7  ; XREF OUT: 0x00000018:MMR_AC1H
  000258D3  C914              mov     AR1, AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  000258D5  236E              || mov T2, AR6
  000258D7  CD16              mov     AR5, AC1L  ; XREF OUT: 0x00000016:MMR_AC1L
loc_258D9:
  ; XREF IN: 0x00025877(Code_Near_Jump), 0x000258CD(Code_Near_Jump)
  000258D9  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  000258DC  A916              mov     AC1L, AR1  ; XREF OUT: 0x00000016:MMR_AC1L
  000258DE  C961              mov     AR1, *AR3
  000258E0  ED0CBF            mov     dbl(ST0), XAR3  ; XREF OUT: 0x0000000C:dword_C
  000258E3  CF61              mov     AR7, *AR3
  000258E5  ED08BF            mov     dbl(ST3_55), XAR3  ; XREF OUT: 0x00000008:MMR_ST3_55
  000258E8  A914              mov     AC0G, AR1  ; XREF OUT: 0x00000014:MMR_AC0G
  000258EA  C961              mov     AR1, *AR3
  000258EC  ED10BF            mov     dbl(AC0L), XAR3  ; XREF OUT: 0x00000010:MMR_AC0L
  000258EF  CE61              mov     AR6, *AR3
  000258F1  4E0E              aadd    #0Eh, SP
  000258F3  50F4              popboth XAR7
  000258F5  50E4              popboth XAR6
  000258F7  50D4              popboth XAR5
  000258F9  3A76              pop     T3, T2
  000258FB  4804              ret
