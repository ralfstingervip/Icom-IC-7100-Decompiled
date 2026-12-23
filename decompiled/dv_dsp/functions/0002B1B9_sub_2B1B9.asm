; ============================================================================
; Function: sub_2B1B9
; Address:  0x0002B1B9 - 0x0002B1DC (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0x00016DB2 (sub_16DB0) [Code_Near_Call]
; Callees (2):
;   -> 0x0002B133 (sub_2B133) [Code_Near_Call]
;   -> 0x0002B505 (sub_2B505) [Code_Near_Call]
; ============================================================================

sub_2B1B9:
  ; XREF IN: 0x00016DB2(Code_Near_Call)
  0002B1B9  50D5              pshboth XAR5
  0002B1BB  4EB8              aadd    #-48h, SP
  0002B1BD  EC01DE            amar    *AR0, XAR5
  0002B1C0  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002B1C3  08FF6D            call    sub_2B133  ; XREF OUT: 0x0002B133:sub_2B133
  0002B1C6  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  0002B1C9  76004848          mov     #48h, T0
  0002B1CD  ECA18E            amar    *AR5, XAR0
  0002B1D0  3DC5              || mov #0Ch, T1
  0002B1D2  6C02B505          call    sub_2B505  ; XREF OUT: 0x0002B505:sub_2B505
  0002B1D6  4E48              aadd    #48h, SP
  0002B1D8  50D4              popboth XAR5
  0002B1DA  4804              ret
