; ============================================================================
; Function: sub_FFF59DC8
; Address:  0xFFF59DC8 - 0xFFF59DEB (size=35 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF59F0C (sub_FFF59EF6) [Code_Near_Call]
;   <- 0xFFF5A2D7 (sub_FFF5A21E) [Code_Near_Call]
; ============================================================================

sub_FFF59DC8:
  ; XREF IN: 0xFFF59F0C(Code_Near_Call), 0xFFF5A2D7(Code_Near_Call)
  FFF59DC8  FB220CD00000      mov.l   #byte_D00C, r2  ; XREF OUT: 0x0000D00C:byte_D00C
  FFF59DCE  EF24              mov.l   r2, r4
  FFF59DD0  754332            mov.l   #32h, r3 ; '2'
loc_FFF59DD3:
  ; XREF IN: 0xFFF59DE1(Code_Near_Jump)
  FFF59DD3  5845              movu.b  [r4], r5
  FFF59DD5  7555FF            cmp     #-1, r5
  FFF59DD8  15                beq.s   loc_FFF59DDD  ; XREF OUT: 0xFFF59DDD:loc_FFF59DDD
  FFF59DD9  6215              add     #1, r5
  FFF59DDB  C345              mov.b   r5, [r4]
loc_FFF59DDD:
  ; XREF IN: 0xFFF59DD8(Code_Near_Jump)
  FFF59DDD  6214              add     #1, r4
  FFF59DDF  6013              sub     #1, r3
  FFF59DE1  21F2              bne.b   loc_FFF59DD3  ; XREF OUT: 0xFFF59DD3:loc_FFF59DD3
  FFF59DE3  6605              mov.l   #0, r5
  FFF59DE5  5B11              movu.b  r1, r1
  FFF59DE7  FE0125            mov.b   r5, [r1, r2]
  FFF59DEA  02                rts
