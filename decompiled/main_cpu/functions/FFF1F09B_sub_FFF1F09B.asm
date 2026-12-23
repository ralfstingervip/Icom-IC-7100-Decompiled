; ============================================================================
; Function: sub_FFF1F09B
; Address:  0xFFF1F09B - 0xFFF1F0CD (size=50 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF1F0E6 (sub_FFF1F0E6) [Code_Near_Call]
; ============================================================================

sub_FFF1F09B:
  ; XREF IN: 0xFFF1F077(Data_Offset)
  FFF1F09B  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1F0A1  B251              movu.b  8[r5], r1
  FFF1F0A3  64F1              and     #0Fh, r1
  FFF1F0A5  05D4F3FE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF1F0A9  6141              cmp     #4, r1
  FFF1F0AB  201F              beq.b   loc_FFF1F0CA  ; XREF OUT: 0xFFF1F0CA:loc_FFF1F0CA
  FFF1F0AD  6161              cmp     #6, r1
  FFF1F0AF  201B              beq.b   loc_FFF1F0CA  ; XREF OUT: 0xFFF1F0CA:loc_FFF1F0CA
  FFF1F0B1  6151              cmp     #5, r1
  FFF1F0B3  2017              beq.b   loc_FFF1F0CA  ; XREF OUT: 0xFFF1F0CA:loc_FFF1F0CA
  FFF1F0B5  FB52FFD50000      mov.l   #byte_D5FF, r5  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF1F0BB  5851              movu.b  [r5], r1
  FFF1F0BD  6614              mov.l   #1, r4
  FFF1F0BF  6623              mov.l   #2, r3
  FFF1F0C1  6602              mov.l   #0, r2
  FFF1F0C3  059BBBFF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF1F0C7  391F00            bsr.w   sub_FFF1F0E6  ; XREF OUT: 0xFFF1F0E6:sub_FFF1F0E6
loc_FFF1F0CA:
  ; XREF IN: 0xFFF1F0AB(Code_Near_Jump), 0xFFF1F0AF(Code_Near_Jump), 0xFFF1F0B3(Code_Near_Jump)
  FFF1F0CA  6601              mov.l   #0, r1
  FFF1F0CC  02                rts
