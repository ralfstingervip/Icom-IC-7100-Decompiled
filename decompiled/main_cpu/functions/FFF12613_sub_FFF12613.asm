; ============================================================================
; Function: sub_FFF12613
; Address:  0xFFF12613 - 0xFFF1262B (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0EA5F (sub_FFF0EA34) [Code_Near_Call]
;   <- 0xFFF35A50 (sub_FFF359DB) [Code_Near_Call]
; ============================================================================

sub_FFF12613:
  ; XREF IN: 0xFFF0EA5F(Code_Near_Call), 0xFFF35A50(Code_Near_Call)
  FFF12613  FB52D0040000      mov.l   #byte_4D0, r5  ; XREF OUT: 0x000004D0:byte_4D0
  FFF12619  6601              mov.l   #0, r1
  FFF1261B  F55601            btst    #6, 1[r5].b
  FFF1261E  200C              beq.b   loc_FFF1262A  ; XREF OUT: 0xFFF1262A:loc_FFF1262A
  FFF12620  B3D4              movu.b  0Eh[r5], r4
  FFF12622  6144              cmp     #4, r4
  FFF12624  14                beq.s   loc_FFF12628  ; XREF OUT: 0xFFF12628:loc_FFF12628
  FFF12625  6154              cmp     #5, r4
  FFF12627  1B                bne.s   loc_FFF1262A  ; XREF OUT: 0xFFF1262A:loc_FFF1262A
loc_FFF12628:
  ; XREF IN: 0xFFF12624(Code_Near_Jump)
  FFF12628  6611              mov.l   #1, r1
loc_FFF1262A:
  ; XREF IN: 0xFFF1261E(Code_Near_Jump), 0xFFF12627(Code_Near_Jump)
  FFF1262A  02                rts
