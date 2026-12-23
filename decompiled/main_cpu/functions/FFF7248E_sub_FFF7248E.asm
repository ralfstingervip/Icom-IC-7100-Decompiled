; ============================================================================
; Function: sub_FFF7248E
; Address:  0xFFF7248E - 0xFFF724AE (size=32 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF724F7 (sub_FFF724C0) [Code_Near_Call]
;   <- 0xFFF741B6 (sub_FFF74196) [Code_Near_Call]
;   <- 0xFFF744D2 (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF74D9C (sub_FFF74BA4) [Code_Near_Call]
;   <- 0xFFF75802 (sub_FFF7572D) [Code_Near_Call]
; ============================================================================

sub_FFF7248E:
  ; XREF IN: 0xFFF724F7(Code_Near_Call), 0xFFF741B6(Code_Near_Call), 0xFFF744D2(Code_Near_Call), 0xFFF74D9C(Code_Near_Call), 0xFFF75802(Code_Near_Call)
  FFF7248E  FB52D82B0000      mov.l   #byte_2BD8, r5  ; XREF OUT: 0x00002BD8:byte_2BD8
  FFF72494  EC54              mov.l   [r5], r4
  FFF72496  A84D              mov.l   4[r4], r5
  FFF72498  6105              cmp     #0, r5
  FFF7249A  2011              beq.b   loc_FFF724AB  ; XREF OUT: 0xFFF724AB:loc_FFF724AB
  FFF7249C  E5540A01          mov.l   28h[r5], 4[r4]
  FFF724A0  6604              mov.l   #0, r4
  FFF724A2  E351              mov.l   r1, [r5]
  FFF724A4  A2DC              mov.l   r4, 2Ch[r5]
  FFF724A6  A2D4              mov.l   r4, 28h[r5]
  FFF724A8  EF51              mov.l   r5, r1
  FFF724AA  02                rts
loc_FFF724AB:
  ; XREF IN: 0xFFF7249A(Code_Near_Jump)
  FFF724AB  6601              mov.l   #0, r1
  FFF724AD  02                rts
