; ============================================================================
; Function: sub_FFF6E6FD
; Address:  0xFFF6E6FD - 0xFFF6E71A (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6E57D (sub_FFF6E4E3) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF6DDD7 (sub_FFF6DDD7) [Code_Near_Call]
;   -> 0xFFF6EA3E (sub_FFF6EA3E) [Code_Near_Call]
;   -> 0xFFF6EAEE (sub_FFF6EAEE) [Code_Near_Jump]
; ============================================================================

sub_FFF6E6FD:
  ; XREF IN: 0xFFF6E57D(Code_Near_Call)
  FFF6E6FD  FB52A0260000      mov.l   #byte_26A0, r5  ; XREF OUT: 0x000026A0:byte_26A0
  FFF6E703  F457              btst    #7, [r5].b
  FFF6E705  2014              beq.b   loc_FFF6E719  ; XREF OUT: 0xFFF6E719:loc_FFF6E719
  FFF6E707  05D0F6FF          bsr.a   sub_FFF6DDD7  ; XREF OUT: 0xFFF6DDD7:sub_FFF6DDD7
  FFF6E70B  6101              cmp     #0, r1
  FFF6E70D  210C              bne.b   loc_FFF6E719  ; XREF OUT: 0xFFF6E719:loc_FFF6E719
  FFF6E70F  6601              mov.l   #0, r1
  FFF6E711  392D03            bsr.w   sub_FFF6EA3E  ; XREF OUT: 0xFFF6EA3E:sub_FFF6EA3E
  FFF6E714  6611              mov.l   #1, r1
  FFF6E716  38D803            bra.w   sub_FFF6EAEE  ; XREF OUT: 0xFFF6EAEE:sub_FFF6EAEE
loc_FFF6E719:
  ; XREF IN: 0xFFF6E705(Code_Near_Jump), 0xFFF6E70D(Code_Near_Jump)
  FFF6E719  02                rts
