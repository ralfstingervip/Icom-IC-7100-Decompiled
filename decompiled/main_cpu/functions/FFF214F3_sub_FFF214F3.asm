; ============================================================================
; Function: sub_FFF214F3
; Address:  0xFFF214F3 - 0xFFF21507 (size=20 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0AF4A (sub_FFF0AF44) [Code_Near_Call]
;   <- 0xFFF1001A (sub_FFF10000) [Code_Near_Call]
;   <- 0xFFF1285C (sub_FFF1281D) [Code_Near_Call]
;   <- 0xFFF27894 (sub_FFF27863) [Code_Near_Call]
;   <- 0xFFF278B3 (sub_FFF27863) [Code_Near_Call]
; ============================================================================

sub_FFF214F3:
  ; XREF IN: 0xFFF0AF4A(Code_Near_Call), 0xFFF1001A(Code_Near_Call), 0xFFF1285C(Code_Near_Call), 0xFFF27894(Code_Near_Call), 0xFFF278B3(Code_Near_Call)
  FFF214F3  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF214F9  5B15              movu.b  r1, r5
  FFF214FB  5941CF            movu.b  0CFh[r4], r1
  FFF214FE  6105              cmp     #0, r5
  FFF21500  16                beq.s   loc_FFF21506  ; XREF OUT: 0xFFF21506:loc_FFF21506
  FFF21501  6101              cmp     #0, r1
  FFF21503  1B                bne.s   loc_FFF21506  ; XREF OUT: 0xFFF21506:loc_FFF21506
  FFF21504  6611              mov.l   #1, r1
loc_FFF21506:
  ; XREF IN: 0xFFF21500(Code_Near_Jump), 0xFFF21503(Code_Near_Jump)
  FFF21506  02                rts
