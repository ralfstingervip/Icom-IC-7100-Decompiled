; ============================================================================
; Function: sub_FFF40A40
; Address:  0xFFF40A40 - 0xFFF40A5E (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF407D6 (sub_FFF407D6) [Code_Near_Jump]
; ============================================================================

sub_FFF40A40:
  ; XREF IN: 0xFFF407D6(Code_Near_Jump)
  FFF40A40  FB32340A0000      mov.l   #byte_A34, r3  ; XREF OUT: 0x00000A34:byte_A34
  FFF40A46  593555            movu.b  55h[r3], r5
  FFF40A49  593450            movu.b  50h[r3], r4
  FFF40A4C  6115              cmp     #1, r5
  FFF40A4E  16                beq.s   loc_FFF40A54  ; XREF OUT: 0xFFF40A54:loc_FFF40A54
  FFF40A4F  EF41              mov.l   r4, r1
  FFF40A51  6175              cmp     #7, r5
  FFF40A53  1A                bne.s   loc_FFF40A5D  ; XREF OUT: 0xFFF40A5D:loc_FFF40A5D
loc_FFF40A54:
  ; XREF IN: 0xFFF40A4E(Code_Near_Jump)
  FFF40A54  6601              mov.l   #0, r1
  FFF40A56  7554DE            cmp     #-22h, r4
  FFF40A59  2B04              ble.b   loc_FFF40A5D  ; XREF OUT: 0xFFF40A5D:loc_FFF40A5D
  FFF40A5B  6691              mov.l   #9, r1
loc_FFF40A5D:
  ; XREF IN: 0xFFF40A53(Code_Near_Jump), 0xFFF40A59(Code_Near_Jump)
  FFF40A5D  02                rts
