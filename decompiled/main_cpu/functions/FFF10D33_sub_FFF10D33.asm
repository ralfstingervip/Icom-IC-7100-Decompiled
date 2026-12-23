; ============================================================================
; Function: sub_FFF10D33
; Address:  0xFFF10D33 - 0xFFF10D4C (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43495 (sub_FFF43483) [Code_Near_Call]
; ============================================================================

sub_FFF10D33:
  ; XREF IN: 0xFFF43495(Code_Near_Call)
  FFF10D33  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF10D39  5A45B105          movu.b  5B1h[r4], r5
  FFF10D3D  FB4217C40000      mov.l   #byte_C417, r4  ; XREF OUT: 0x0000C417:byte_C417
  FFF10D43  6105              cmp     #0, r5
  FFF10D45  1C                bne.s   loc_FFF10D49  ; XREF OUT: 0xFFF10D49:loc_FFF10D49
  FFF10D46  C341              mov.b   r1, [r4]
  FFF10D48  02                rts
loc_FFF10D49:
  ; XREF IN: 0xFFF10D45(Code_Near_Jump)
  FFF10D49  8049              mov.b   r1, 1[r4]
  FFF10D4B  02                rts
