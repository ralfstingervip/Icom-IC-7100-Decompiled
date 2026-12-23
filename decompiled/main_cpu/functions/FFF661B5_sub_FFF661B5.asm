; ============================================================================
; Function: sub_FFF661B5
; Address:  0xFFF661B5 - 0xFFF661CF (size=26 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF1CC5C (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF29189 (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF64C40 (sub_FFF64B25) [Code_Near_Call]
;   <- 0xFFF681DD (sub_FFF680B6) [Code_Near_Call]
;   <- 0xFFF684F1 (sub_FFF6846E) [Code_Near_Call]
;   <- 0xFFF6850F (sub_FFF6846E) [Code_Near_Jump]
;   <- 0xFFF6872A (sub_FFF6871C) [Code_Near_Jump]
;   <- 0xFFF6890E (sub_FFF688F6) [Code_Near_Call]
;   <- 0xFFF6BCC2 (sub_FFF6BCC2) [Code_Near_Jump]
;   <- 0xFFF6BF02 (sub_FFF6BEEC) [Code_Near_Jump]
;   <- 0xFFF6BF5C (sub_FFF6BF5C) [Code_Near_Call]
; ============================================================================

sub_FFF661B5:
  ; XREF IN: 0xFFF1CC5C(Code_Near_Call), 0xFFF29189(Code_Near_Call), 0xFFF64C40(Code_Near_Call), 0xFFF681DD(Code_Near_Call), 0xFFF684F1(Code_Near_Call), 0xFFF6850F(Code_Near_Jump), 0xFFF6872A(Code_Near_Jump), 0xFFF6890E(Code_Near_Call), ... (+3)
  FFF661B5  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF661BB  B04D              movu.b  1[r4], r5
  FFF661BD  6105              cmp     #0, r5
  FFF661BF  200F              beq.b   loc_FFF661CE  ; XREF OUT: 0xFFF661CE:loc_FFF661CE
  FFF661C1  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF661C7  F056              bset    #6, [r5].b
  FFF661C9  F054              bset    #4, [r5].b
  FFF661CB  3C4100            mov.b   #0, 1[r4]
loc_FFF661CE:
  ; XREF IN: 0xFFF661BF(Code_Near_Jump)
  FFF661CE  02                rts
