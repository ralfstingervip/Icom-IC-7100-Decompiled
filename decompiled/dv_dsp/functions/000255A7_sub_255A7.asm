; ============================================================================
; Function: sub_255A7
; Address:  0x000255A7 - 0x000255EB (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0x000259D1 (sub_258FD) [Code_Near_Call]
; Callees (1):
;   -> 0x00028272 (sub_28272) [Code_Near_Call]
; ============================================================================

sub_255A7:
  ; XREF IN: 0x000259D1(Code_Near_Call)
  000255A7  5066              psh     T2
  000255A9  50D5              pshboth XAR5
  000255AB  50E5              pshboth XAR6
  000255AD  50F5              pshboth XAR7
  000255AF  4EFF              aadd    #-1, SP
  000255B1  EC01DE            amar    *AR0, XAR5
  000255B4  EC41EE            amar    *AR2, XAR6
  000255B7  EC21FE            amar    *AR1, XAR7
  000255BA  ECC18E            amar    *AR6, XAR0
  000255BD  2346              || mov T0, T2
  000255BF  6C028272          call    sub_28272  ; XREF OUT: 0x00028272:sub_28272
  000255C3  043619            bcc     loc_255DF, T2 <= #0  ; XREF OUT: 0x000255DF:loc_255DF
  000255C6  7C000196          sub     #1, T2, AR1
  000255CA  529E              mov     AR1, BRC0
  000255CC  ECA1AE            amar    *AR5, XAR2
  000255CF  ECE1BE            amar    *AR7, XAR3
  000255D2  ECC1CE            amar    *AR6, XAR4
  000255D5  4A86              rptblocal loc_255DD  ; XREF OUT: 0x000255DD:loc_255DD
  000255D7  D88354            sub     T0, *AR4+, T1
  000255DA  DD6307            mov     *AR3+ << T1, AC0
loc_255DD:
  ; XREF IN: 0x000255D5(Data_Informational)
  000255DD  C043              mov     AC0, *AR2+
loc_255DF:
  ; XREF IN: 0x000255C3(Code_Near_Jump)
  000255DF  4E01              aadd    #1, SP
  000255E1  50F4              popboth XAR7
  000255E3  50E4              popboth XAR6
  000255E5  50D4              popboth XAR5
  000255E7  5062              pop     T2
  000255E9  4804              ret
