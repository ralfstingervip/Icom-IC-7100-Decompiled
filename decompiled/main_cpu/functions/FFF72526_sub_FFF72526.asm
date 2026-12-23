; ============================================================================
; Function: sub_FFF72526
; Address:  0xFFF72526 - 0xFFF7254A (size=36 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF72555 (sub_FFF7254A) [Code_Near_Call]
;   <- 0xFFF74538 (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF7470B (sub_FFF746A5) [Code_Near_Call]
;   <- 0xFFF751A2 (sub_FFF74EB4) [Code_Near_Call]
; ============================================================================

sub_FFF72526:
  ; XREF IN: 0xFFF72555(Code_Near_Call), 0xFFF74538(Code_Near_Call), 0xFFF7470B(Code_Near_Call), 0xFFF751A2(Code_Near_Call)
  FFF72526  AA94              mov.l   28h[r1], r4
  FFF72528  FB52D82B0000      mov.l   #byte_2BD8, r5  ; XREF OUT: 0x00002BD8:byte_2BD8
  FFF7252E  EC53              mov.l   [r5], r3
  FFF72530  AA9D              mov.l   2Ch[r1], r5
  FFF72532  6104              cmp     #0, r4
  FFF72534  17                beq.s   loc_FFF7253B  ; XREF OUT: 0xFFF7253B:loc_FFF7253B
  FFF72535  A2CD              mov.l   r5, 2Ch[r4]
  FFF72537  AA94              mov.l   28h[r1], r4
  FFF72539  AA9D              mov.l   2Ch[r1], r5
loc_FFF7253B:
  ; XREF IN: 0xFFF72534(Code_Near_Jump)
  FFF7253B  6105              cmp     #0, r5
  FFF7253D  14                beq.s   loc_FFF72541  ; XREF OUT: 0xFFF72541:loc_FFF72541
  FFF7253E  A2D4              mov.l   r4, 28h[r5]
  FFF72540  0B                bra.s   loc_FFF72543  ; XREF OUT: 0xFFF72543:loc_FFF72543
loc_FFF72541:
  ; XREF IN: 0xFFF7253D(Code_Near_Jump)
  FFF72541  A0B4              mov.l   r4, 8[r3]
loc_FFF72543:
  ; XREF IN: 0xFFF72540(Code_Near_Jump)
  FFF72543  3E1A00            mov.l   #0, 28h[r1]
  FFF72546  3E1B00            mov.l   #0, 2Ch[r1]
  FFF72549  02                rts
