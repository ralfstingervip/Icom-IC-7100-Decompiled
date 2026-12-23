; ============================================================================
; Function: sub_FFF6D38E
; Address:  0xFFF6D38E - 0xFFF6D3AB (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6D20E (sub_FFF6D174) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF6DDD7 (sub_FFF6DDD7) [Code_Near_Call]
;   -> 0xFFF6D6CF (sub_FFF6D6CF) [Code_Near_Call]
;   -> 0xFFF6D77F (sub_FFF6D77F) [Code_Near_Jump]
; ============================================================================

sub_FFF6D38E:
  ; XREF IN: 0xFFF6D20E(Code_Near_Call)
  FFF6D38E  FB5268250000      mov.l   #byte_2568, r5  ; XREF OUT: 0x00002568:byte_2568
  FFF6D394  F457              btst    #7, [r5].b
  FFF6D396  2014              beq.b   loc_FFF6D3AA  ; XREF OUT: 0xFFF6D3AA:loc_FFF6D3AA
  FFF6D398  053F0A00          bsr.a   sub_FFF6DDD7  ; XREF OUT: 0xFFF6DDD7:sub_FFF6DDD7
  FFF6D39C  6101              cmp     #0, r1
  FFF6D39E  210C              bne.b   loc_FFF6D3AA  ; XREF OUT: 0xFFF6D3AA:loc_FFF6D3AA
  FFF6D3A0  6601              mov.l   #0, r1
  FFF6D3A2  392D03            bsr.w   sub_FFF6D6CF  ; XREF OUT: 0xFFF6D6CF:sub_FFF6D6CF
  FFF6D3A5  6611              mov.l   #1, r1
  FFF6D3A7  38D803            bra.w   sub_FFF6D77F  ; XREF OUT: 0xFFF6D77F:sub_FFF6D77F
loc_FFF6D3AA:
  ; XREF IN: 0xFFF6D396(Code_Near_Jump), 0xFFF6D39E(Code_Near_Jump)
  FFF6D3AA  02                rts
