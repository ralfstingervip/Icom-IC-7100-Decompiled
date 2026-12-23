; ============================================================================
; Function: sub_2A4E5
; Address:  0x0002A4E5 - 0x0002A509 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x00025452 (sub_253D6) [Code_Near_Call]
; Callees (2):
;   -> 0x0002A3E6 (sub_2A3E6) [Code_Near_Call]
;   -> 0x0002A476 (sub_2A476) [Code_Near_Call]
; ============================================================================

sub_2A4E5:
  ; XREF IN: 0x00025452(Code_Near_Call)
  0002A4E5  5066              psh     T2
  0002A4E7  50D5              pshboth XAR5
  0002A4E9  4E97              aadd    #-69h, SP
  0002A4EB  EC01DE            amar    *AR0, XAR5
  0002A4EE  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002A4F1  2346              || mov T0, T2
  0002A4F3  08FEF0            call    sub_2A3E6  ; XREF OUT: 0x0002A3E6:sub_2A3E6
  0002A4F6  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  0002A4F9  ECA18E            amar    *AR5, XAR0
  0002A4FC  2364              || mov T2, T0
  0002A4FE  08FF75            call    sub_2A476  ; XREF OUT: 0x0002A476:sub_2A476
  0002A501  4E69              aadd    #69h, SP
  0002A503  50D4              popboth XAR5
  0002A505  5062              pop     T2
  0002A507  4804              ret
