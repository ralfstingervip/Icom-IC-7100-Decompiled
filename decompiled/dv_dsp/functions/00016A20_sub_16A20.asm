; ============================================================================
; Function: sub_16A20
; Address:  0x00016A20 - 0x00016A52 (size=50 bytes, chunks=1)
; Callers (1):
;   <- 0x00016C20 (sub_16C1E) [Code_Near_Call]
; ============================================================================

sub_16A20:
  ; XREF IN: 0x00016C20(Code_Near_Call)
  00016A20  A9517016          mov     port(#7016h), AR1
  00016A24  7D800099          and     #8000h, AR1, AR1
  00016A28  1A6799            or      #67h, AR1, AR1
  00016A2B  C9517016          mov     AR1, port(#7016h)
  00016A2F  FB5131047018      mov     #3104h, port(#7018h)
  00016A35  E65100701A        mov     #0, port(#701Ah)
  00016A3A  EC31BE004A33      amar    *(#word_9466), XAR3  ; XREF OUT: 0x00009466:word_9466
  00016A40  4C03              rpt     #3
  00016A42  E66300            mov     #0, *AR3+
  00016A45  EC31BE004A37      amar    *(#word_946E), XAR3  ; XREF OUT: 0x0000946E:word_946E
  00016A4B  4C03              rpt     #3
  00016A4D  E66300            mov     #0, *AR3+
  00016A50  4804              ret
