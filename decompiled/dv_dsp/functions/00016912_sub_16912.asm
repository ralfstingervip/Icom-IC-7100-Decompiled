; ============================================================================
; Function: sub_16912
; Address:  0x00016912 - 0x00016932 (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0x0001693B (sub_16932) [Code_Near_Call]
;   <- 0x00016997 (sub_16995) [Code_Near_Call]
; ============================================================================

sub_16912:
  ; XREF IN: 0x0001693B(Code_Near_Call), 0x00016997(Code_Near_Call)
  00016912  FB513CF91C02      mov     #3CF9h, port(#1C02h)
  00016918  E6513D1C03        mov     #3Dh, port(#1C03h)
  0001691D  E651001C3A        mov     #0, port(#1C3Ah)
  00016922  E651001C3B        mov     #0, port(#1C3Bh)
  00016927  E6510E0001        mov     #0Eh, port(#SAMPLE)
  0001692C  7A00000C          idle
  00016930  4804              ret
