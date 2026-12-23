; ============================================================================
; Function: sub_16BE5
; Address:  0x00016BE5 - 0x00016BF5 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0x000168C9 (sub_168AC) [Code_Near_Call]
; ============================================================================

sub_16BE5:
  ; XREF IN: 0x000168C9(Code_Near_Call)
  00016BE5  E651001C1F        mov     #0, port(#1C1Fh)
  00016BEA  4C04              rpt     #4
  00016BEC  20                nop
  00016BED  FB5120001C22      mov     #2000h, port(#1C22h)
  00016BF3  4804              ret
