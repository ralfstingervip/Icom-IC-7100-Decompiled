; ============================================================================
; Function: sub_23159
; Address:  0x00023159 - 0x000231C1 (size=104 bytes, chunks=1)
; Callers (2):
;   <- 0x00023315 (sub_231C1) [Code_Near_Call]
;   <- 0x0002338F (sub_231C1) [Code_Near_Call]
; Callees (2):
;   -> 0x00026577 (sub_26577) [Code_Near_Call]
;   -> 0x000265AC (sub_265AC) [Code_Near_Call]
; ============================================================================

sub_23159:
  ; XREF IN: 0x00023315(Code_Near_Call), 0x0002338F(Code_Near_Call)
  00023159  3876              psh     T3, T2
  0002315B  50D5              pshboth XAR5
  0002315D  50E5              pshboth XAR6
  0002315F  50F5              pshboth XAR7
  00023161  4EFA              aadd    #-6, SP
  00023163  EC01DE            amar    *AR0, XAR5
  00023166  EC21FE            amar    *AR1, XAR7
  00023169  EB0418            mov     AC1, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002316C  23A7              || mov AR2, T3
  0002316E  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00023171  2346              || mov T0, T2
  00023173  04353A            bcc     loc_231B0, T1 <= #0  ; XREF OUT: 0x000231B0:loc_231B0
  00023176  52B0              mov     AR3, hi(AC0)
  00023178  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002317B  235E              || mov T1, AR6
loc_2317D:
  ; XREF IN: 0x000231AD(Code_Near_Jump)
  0002317D  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00023180  4792              || bclr SATD
  00023182  ECE19E            amar    *AR7, XAR1
  00023185  2374              || mov T3, T0
  00023187  6C026577          call    sub_26577  ; XREF OUT: 0x00026577:sub_26577
  0002318B  ED0418            mov     dbl(ST0_55), AC1  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002318E  6C0265AC          call    sub_265AC  ; XREF OUT: 0x000265AC:sub_265AC
  00023192  ED0418            mov     dbl(ST0_55), AC1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00023195  5D09              || sfts AC0, T2
  00023197  ED0850            add     dbl(ST3_55), AC1  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002319A  100500            sfts    AC0, #0
  0002319D  EB0418            mov     AC1, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  000231A0  4793              || bset SATD
  000231A2  20                nop
  000231A3  20                nop
  000231A4  20                nop
  000231A5  EDA100            add     dbl(*AR5), AC0
  000231A8  431E              || sub #1, AR6
  000231AA  EBA308            mov     AC0, dbl(*AR5+)
  000231AD  041ECD            bcc     loc_2317D, AR6 != #0  ; XREF OUT: 0x0002317D:loc_2317D
loc_231B0:
  ; XREF IN: 0x00023173(Code_Near_Jump)
  000231B0  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  000231B3  4E06              aadd    #6, SP
  000231B5  50F4              popboth XAR7
  000231B7  50E4              popboth XAR6
  000231B9  50D4              popboth XAR5
  000231BB  3A76              pop     T3, T2
  000231BD  4692              bclr    SATD
  000231BF  4804              ret
