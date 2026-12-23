; ============================================================================
; Function: sub_14425
; Address:  0x00014425 - 0x00014466 (size=65 bytes, chunks=1)
; Callers (1):
;   <- 0x0001262A (sub_12618) [Code_Near_Call]
; Callees (3):
;   -> 0x000140A4 (sub_140A4) [Code_Near_Call]
;   -> 0x00016D0D (sub_16D0D) [Code_Near_Call]
;   -> 0x00016D94 (sub_16D94) [Code_Near_Call]
; ============================================================================

sub_14425:
  ; XREF IN: 0x0001262A(Code_Near_Call)
  00014425  50D5              pshboth XAR5
  00014427  08FC7A            call    sub_140A4  ; XREF OUT: 0x000140A4:sub_140A4
  0001442A  EC31DE001924      amar    *(#word_3248), XAR5  ; XREF OUT: 0x00003248:word_3248
  00014430  ECA1BE            amar    *AR5, XAR3
  00014433  B46F14C9          amar    *+AR3(#14C9h)
  00014437  4C02              rpt     #2
  00014439  E66300            mov     #0, *AR3+
  0001443C  ECA18E            amar    *AR5, XAR0
  0001443F  3D14              || mov #1, T0
  00014441  B40F0BF6          amar    *+AR0(#0BF6h)
  00014445  6C016D0D          call    sub_16D0D  ; XREF OUT: 0x00016D0D:sub_16D0D
  00014449  ECA18E            amar    *AR5, XAR0
  0001444C  3D14              || mov #1, T0
  0001444E  B40F0BEC          amar    *+AR0(#0BECh)
  00014452  6C016D94          call    sub_16D94  ; XREF OUT: 0x00016D94:sub_16D94
  00014456  E63100002DF7      mov     #0, *(#word_5BEE)  ; XREF OUT: 0x00005BEE:word_5BEE
  0001445C  E63101002DF8      mov     #1, *(#word_5BF0)  ; XREF OUT: 0x00005BF0:word_5BF0
  00014462  50D4              popboth XAR5
  00014464  4804              ret
