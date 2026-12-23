; ============================================================================
; Function: sub_FFF43801
; Address:  0xFFF43801 - 0xFFF4382A (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43863 (sub_FFF43863) [Code_Near_Call]
; ============================================================================

sub_FFF43801:
  ; XREF IN: 0xFFF43863(Code_Near_Call)
  FFF43801  FB326BDB0000      mov.l   #byte_DB6B, r3  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF43807  B13D              movu.b  5[r3], r5
  FFF43809  6105              cmp     #0, r5
  FFF4380B  201E              beq.b   loc_FFF43829  ; XREF OUT: 0xFFF43829:loc_FFF43829
  FFF4380D  FB522ADA0000      mov.l   #byte_DA2A, r5  ; XREF OUT: 0x0000DA2A:byte_DA2A
  FFF43813  5855              movu.b  [r5], r5
  FFF43815  6105              cmp     #0, r5
  FFF43817  2112              bne.b   loc_FFF43829  ; XREF OUT: 0xFFF43829:loc_FFF43829
  FFF43819  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4381F  5845              movu.b  [r4], r5
  FFF43821  3C3500            mov.b   #0, 5[r3]
  FFF43824  753570            or      #70h, r5 ; 'p'
  FFF43827  C345              mov.b   r5, [r4]
loc_FFF43829:
  ; XREF IN: 0xFFF4380B(Code_Near_Jump), 0xFFF43817(Code_Near_Jump)
  FFF43829  02                rts
