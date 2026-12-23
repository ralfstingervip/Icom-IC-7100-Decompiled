; ============================================================================
; Function: sub_FFF4D16E
; Address:  0xFFF4D16E - 0xFFF4D196 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4C6FE (sub_FFF4C6B3) [Code_Near_Call]
; ============================================================================

sub_FFF4D16E:
  ; XREF IN: 0xFFF4C6FE(Code_Near_Call)
  FFF4D16E  FB42A0120000      mov.l   #byte_12A0, r4  ; XREF OUT: 0x000012A0:byte_12A0
  FFF4D174  59458C            movu.b  8Ch[r4], r5
  FFF4D177  6601              mov.l   #0, r1
  FFF4D179  6105              cmp     #0, r5
  FFF4D17B  211A              bne.b   loc_FFF4D195  ; XREF OUT: 0xFFF4D195:loc_FFF4D195
  FFF4D17D  FB42A0120000      mov.l   #byte_12A0, r4  ; XREF OUT: 0x000012A0:byte_12A0
loc_FFF4D183:
  ; XREF IN: 0xFFF4D193(Code_Near_Jump)
  FFF4D183  FED145            movu.w  [r1, r4], r5
  FFF4D186  7705FFFF00        cmp     #0FFFFh, r5
  FFF4D18B  12                beq.s   loc_FFF4D195  ; XREF OUT: 0xFFF4D195:loc_FFF4D195
  FFF4D18C  6211              add     #1, r1
  FFF4D18E  5B11              movu.b  r1, r1
  FFF4D190  755114            cmp     #14h, r1
  FFF4D193  23F0              bltu.b  loc_FFF4D183  ; XREF OUT: 0xFFF4D183:loc_FFF4D183
loc_FFF4D195:
  ; XREF IN: 0xFFF4D17B(Code_Near_Jump), 0xFFF4D18B(Code_Near_Jump)
  FFF4D195  02                rts
