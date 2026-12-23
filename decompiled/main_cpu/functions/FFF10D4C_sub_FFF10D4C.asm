; ============================================================================
; Function: sub_FFF10D4C
; Address:  0xFFF10D4C - 0xFFF10D67 (size=27 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0AEE8 (sub_FFF0AEE4) [Code_Near_Call]
;   <- 0xFFF13074 (sub_FFF1268F) [Code_Near_Call]
;   <- 0xFFF4348B (sub_FFF43483) [Code_Near_Call]
; ============================================================================

sub_FFF10D4C:
  ; XREF IN: 0xFFF0AEE8(Code_Near_Call), 0xFFF13074(Code_Near_Call), 0xFFF4348B(Code_Near_Call)
  FFF10D4C  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF10D52  5A45B105          movu.b  5B1h[r4], r5
  FFF10D56  FB4217C40000      mov.l   #byte_C417, r4  ; XREF OUT: 0x0000C417:byte_C417
  FFF10D5C  6105              cmp     #0, r5
  FFF10D5E  14                beq.s   loc_FFF10D62  ; XREF OUT: 0xFFF10D62:loc_FFF10D62
  FFF10D5F  B04D              movu.b  1[r4], r5
  FFF10D61  0B                bra.s   loc_FFF10D64  ; XREF OUT: 0xFFF10D64:loc_FFF10D64
loc_FFF10D62:
  ; XREF IN: 0xFFF10D5E(Code_Near_Jump)
  FFF10D62  5845              movu.b  [r4], r5
loc_FFF10D64:
  ; XREF IN: 0xFFF10D61(Code_Near_Jump)
  FFF10D64  EF51              mov.l   r5, r1
  FFF10D66  02                rts
