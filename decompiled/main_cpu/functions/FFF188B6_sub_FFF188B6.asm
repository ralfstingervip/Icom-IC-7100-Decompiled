; ============================================================================
; Function: sub_FFF188B6
; Address:  0xFFF188B6 - 0xFFF188D4 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B78E (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF188B6:
  ; XREF IN: 0xFFF1B78E(Code_Near_Call)
  FFF188B6  FB5EC08008        mov.l   #byte_880C0, r5  ; XREF OUT: 0x000880C0:byte_880C0
  FFF188BB  FB3250340000      mov.l   #byte_3450, r3  ; XREF OUT: 0x00003450:byte_3450
  FFF188C1  3C541F            mov.b   #1Fh, 4[r5]
  FFF188C4  3C5500            mov.b   #0, 5[r5]
  FFF188C7  F8590002          mov.w   #200h, [r5]
  FFF188CB  F939060002        mov.w   #200h, 0Ch[r3]
  FFF188D0  F15604            bset    #6, 4[r5].b
  FFF188D3  02                rts
