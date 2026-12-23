; ============================================================================
; Function: sub_26048
; Address:  0x00026048 - 0x0002613A (size=242 bytes, chunks=1)
; Callers (1):
;   <- 0x0002623E (sub_261C8) [Code_Near_Call]
; Callees (2):
;   -> 0x00028311 (sub_28311) [Code_Near_Call]
;   -> 0x00024059 (sub_24059) [Code_Near_Call]
; ============================================================================

sub_26048:
  ; XREF IN: 0x0002623E(Code_Near_Call)
  00026048  3876              psh     T3, T2
  0002604A  50D5              pshboth XAR5
  0002604C  50E5              pshboth XAR6
  0002604E  50F5              pshboth XAR7
  00026050  4EF6              aadd    #-0Ah, SP
  00026052  CB08              mov     AR3, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026054  EB0495            mov     XAR1, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026057  234E              || mov T0, AR6
  00026059  EC01DE            amar    *AR0, XAR5
  0002605C  23E0              || mov AR6, AC0
  0002605E  CC0A              mov     AR4, @MMR_ST3_55+2  ; XREF OUT: 0x0000000A
  00026060  11053D            || sfts AC0, #-3
  00026063  C00C              mov     AC0, ST0  ; XREF OUT: 0x0000000C:dword_C
  00026065  2356              || mov T1, T2
  00026067  ED20FF            mov     dbl(AR0), XAR7  ; XREF OUT: 0x00000020:MMR_AR0
  0002606A  A521              mov     *AR1, T1
  0002606C  23A7              || mov AR2, T3
  0002606E  ECA19E            amar    *AR5, XAR1
  00026071  2304              || mov AC0, T0
  00026073  7B0001A5          add     #1, T1, AR2
  00026077  6C028311          call    sub_28311  ; XREF OUT: 0x00028311:sub_28311
  0002607B  A90A              mov     @MMR_ST3_55+2, AR1  ; XREF OUT: 0x0000000A
  0002607D  127490            cmp     T3 < AR1, TC1
  00026080  7B000197          add     #1, T3, AR1
  00026084  9EF4              xccpart !TC1
  00026086  4019              add     #1, AR1
  00026088  9EE4              xccpart TC1
  0002608A  C90E              mov     AR1, ST1  ; XREF OUT: 0x0000000E
  0002608C  A90C              mov     ST0, AR1  ; XREF OUT: 0x0000000C:dword_C
  0002608E  1298E0            cmp     AR1 >= AR6, TC1
  00026091  6D640090          bcc     loc_26125, TC1  ; XREF OUT: 0x00026125:loc_26125
  00026095  A50A              mov     @MMR_ST3_55+2, T1  ; XREF OUT: 0x0000000A
  00026097  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026099  D60CFF            add     ST0, AR7  ; XREF OUT: 0x0000000C:dword_C
  0002609C  D70E55            sub     ST1, T1  ; XREF OUT: 0x0000000E
  0002609F  D60CDD            add     ST0, AR5  ; XREF OUT: 0x0000000C:dword_C
  000260A2  5390              || mov AR1, hi(AC0)
  000260A4  D70CEE            sub     ST0, AR6  ; XREF OUT: 0x0000000C:dword_C
  000260A7  5D05              || sfts AC0, T1
  000260A9  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000260AC  20                nop
  000260AD  D70E77            sub     ST1, T3  ; XREF OUT: 0x0000000E
loc_260B0:
  ; XREF IN: 0x00026122(Code_Near_Jump)
  000260B0  4663              bset    FRCT
  000260B2  D3E306            mpym    *AR7+, T2, AC0
  000260B5  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  000260B8  5D8D              || sfts AC0, T3, AC2
  000260BA  2620              sub     AC2, AC0
  000260BC  040033            bcc     loc_260F2, AC0 == #0  ; XREF OUT: 0x000260F2:loc_260F2
  000260BF  A90E              mov     ST1, AR1  ; XREF OUT: 0x0000000E
  000260C1  EC108E            amar    AC0L, XAR0  ; XREF OUT: 0x00000010:MMR_AC0L
  000260C4  C910              mov     AR1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  000260C6  4762              || bclr FRCT
  000260C8  6C024059          call    sub_24059  ; XREF OUT: 0x00024059:sub_24059
  000260CC  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  000260CF  4405              mov     hi(AC0), T1
  000260D1  EC108E            amar    AC0L, XAR0  ; XREF OUT: 0x00000010:MMR_AC0L
  000260D4  8DA183            mpym    *AR5, T1, AC0
  000260D7  A905              || mov *AR3, AR1
  000260D9  D61099            add     AC0L, AR1  ; XREF OUT: 0x00000010:MMR_AC0L
  000260DC  C910              mov     AR1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  000260DE  4550              || sfts AC0, #1
  000260E0  6C024059          call    sub_24059  ; XREF OUT: 0x00024059:sub_24059
  000260E4  A910              mov     AC0L, AR1  ; XREF OUT: 0x00000010:MMR_AC0L
  000260E6  3D2A              || mov #2, AR2
  000260E8  1294A0            cmp     AR1 < AR2, TC1
  000260EB  6464              bcc     loc_260F5, TC1  ; XREF OUT: 0x000260F5:loc_260F5
  000260ED  E61001            mov     #1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  000260F0  4A23              b       loc_26115  ; XREF OUT: 0x00026115:loc_26115
loc_260F2:
  ; XREF IN: 0x000260BC(Code_Near_Jump)
  000260F2  E61000            mov     #0, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
loc_260F5:
  ; XREF IN: 0x000260EB(Code_Near_Jump)
  000260F5  A510              mov     AC0L, T1  ; XREF OUT: 0x00000010:MMR_AC0L
  000260F7  4215              sub     #1, T1
  000260F9  5C05              sfts    AC0, T1
  000260FB  764CCD98          mov     #4CCDh, AR1
  000260FF  450A              || mov hi(AC0), AR2
  00026101  12A890            cmp     AR2 >= AR1, TC1
  00026104  E61001            mov     #1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  00026107  4505              || mov hi(AC0), T1
  00026109  6564              bcc     loc_26115, TC1  ; XREF OUT: 0x00026115:loc_26115
  0002610B  76200098          mov     #2000h, AR1
  0002610F  4505              || mov hi(AC0), T1
  00026111  2E95              max     AR1, T1
  00026113  4A04              b       loc_26119  ; XREF OUT: 0x00026119:loc_26119
loc_26115:
  ; XREF IN: 0x000260F0(Code_Near_Jump), 0x00026109(Code_Near_Jump)
  00026115  764CCD58          mov     #4CCDh, T1
loc_26119:
  ; XREF IN: 0x00026113(Code_Near_Jump)
  00026119  4663              bset    FRCT
  0002611B  D3A105            mpym    *AR5, T1, AC0
  0002611E  421E              sub     #1, AR6
  00026120  BCA3              mov     hi(AC0), *AR5+
  00026122  041E8B            bcc     loc_260B0, AR6 != #0  ; XREF OUT: 0x000260B0:loc_260B0
loc_26125:
  ; XREF IN: 0x00026091(Code_Near_Jump)
  00026125  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026128  4762              || bclr FRCT
  0002612A  F7610001          add     #1, *AR3
  0002612E  4E0A              aadd    #0Ah, SP
  00026130  50F4              popboth XAR7
  00026132  50E4              popboth XAR6
  00026134  50D4              popboth XAR5
  00026136  3A76              pop     T3, T2
  00026138  4804              ret
