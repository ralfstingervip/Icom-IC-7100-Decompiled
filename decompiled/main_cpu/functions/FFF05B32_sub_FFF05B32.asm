; ============================================================================
; Function: sub_FFF05B32
; Address:  0xFFF05B32 - 0xFFF05B47 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF21128 (sub_FFF210FB) [Code_Near_Call]
; ============================================================================

sub_FFF05B32:
  ; XREF IN: 0xFFF21128(Code_Near_Call)
  FFF05B32  FB4284020000      mov.l   #byte_284, r4  ; XREF OUT: 0x00000284:byte_284
  FFF05B38  5845              movu.b  [r4], r5
  FFF05B3A  6601              mov.l   #0, r1
  FFF05B3C  6105              cmp     #0, r5
  FFF05B3E  10                beq.s   loc_FFF05B46  ; XREF OUT: 0xFFF05B46:loc_FFF05B46
  FFF05B3F  B0C5              movu.b  2[r4], r5
  FFF05B41  6105              cmp     #0, r5
  FFF05B43  1B                bne.s   loc_FFF05B46  ; XREF OUT: 0xFFF05B46:loc_FFF05B46
  FFF05B44  6611              mov.l   #1, r1
loc_FFF05B46:
  ; XREF IN: 0xFFF05B3E(Code_Near_Jump), 0xFFF05B43(Code_Near_Jump)
  FFF05B46  02                rts
