; ============================================================================
; Function: sub_FFF212DC
; Address:  0xFFF212DC - 0xFFF212F5 (size=25 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF213B4 (sub_FFF21368) [Code_Near_Call]
;   <- 0xFFF216FF (sub_FFF216C7) [Code_Near_Call]
; ============================================================================

sub_FFF212DC:
  ; XREF IN: 0xFFF213B4(Code_Near_Call), 0xFFF216FF(Code_Near_Call)
  FFF212DC  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF212E2  5A45B105          movu.b  5B1h[r4], r5
  FFF212E6  FB42B1C20000      mov.l   #byte_C2B1, r4  ; XREF OUT: 0x0000C2B1:byte_C2B1
  FFF212EC  6105              cmp     #0, r5
  FFF212EE  1C                bne.s   loc_FFF212F2  ; XREF OUT: 0xFFF212F2:loc_FFF212F2
  FFF212EF  C341              mov.b   r1, [r4]
  FFF212F1  02                rts
loc_FFF212F2:
  ; XREF IN: 0xFFF212EE(Code_Near_Jump)
  FFF212F2  8049              mov.b   r1, 1[r4]
  FFF212F4  02                rts
