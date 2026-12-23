; ============================================================================
; Function: sub_FFF437C5
; Address:  0xFFF437C5 - 0xFFF437EF (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37E34 (sub_FFF37E22) [Code_Near_Call]
; ============================================================================

sub_FFF437C5:
  ; XREF IN: 0xFFF37E34(Code_Near_Call), 0xFFF83D30(Data_Offset)
  FFF437C5  FB4200370000      mov.l   #byte_3700, r4  ; XREF OUT: 0x00003700:byte_3700
  FFF437CB  F84500            mov.w   #0, [r4]
  FFF437CE  FB4234BF0000      mov.l   #byte_BF34, r4  ; XREF OUT: 0x0000BF34:byte_BF34
  FFF437D4  5845              movu.b  [r4], r5
  FFF437D6  6105              cmp     #0, r5
  FFF437D8  200C              beq.b   loc_FFF437E4  ; XREF OUT: 0xFFF437E4:loc_FFF437E4
  FFF437DA  B0C5              movu.b  2[r4], r5
  FFF437DC  FB426BDB0000      mov.l   #byte_DB6B, r4  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF437E2  80CD              mov.b   r5, 3[r4]
loc_FFF437E4:
  ; XREF IN: 0xFFF437D8(Code_Near_Jump)
  FFF437E4  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF437EA  F056              bset    #6, [r5].b
  FFF437EC  F055              bset    #5, [r5].b
  FFF437EE  02                rts
