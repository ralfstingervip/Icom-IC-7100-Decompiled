; ============================================================================
; Function: sub_F011
; Address:  0x0000F011 - 0x0000F031 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0x0000F111 (sub_F0FE) [Code_Near_Call]
; ============================================================================

sub_F011:
  ; XREF IN: 0x0000F111(Code_Near_Call)
  0000F011  FB513CF91C02      mov     #3CF9h, port(#1C02h)
  0000F017  E6513D1C03        mov     #3Dh, port(#1C03h)
  0000F01C  E651001C3A        mov     #0, port(#1C3Ah)
  0000F021  E651001C3B        mov     #0, port(#1C3Bh)
  0000F026  E6510E0001        mov     #0Eh, port(#SAMPLE)
  0000F02B  7A00000C          idle
  0000F02F  4804              ret
