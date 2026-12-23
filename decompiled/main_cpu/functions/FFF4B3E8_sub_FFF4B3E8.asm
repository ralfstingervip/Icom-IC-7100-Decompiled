; ============================================================================
; Function: sub_FFF4B3E8
; Address:  0xFFF4B3E8 - 0xFFF4B3FE (size=22 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF3B655 (sub_FFF3B63F) [Code_Near_Call]
;   <- 0xFFF3B663 (sub_FFF3B63F) [Code_Near_Call]
;   <- 0xFFF4B402 (sub_FFF4B3FE) [Code_Near_Call]
;   <- 0xFFF4B40C (sub_FFF4B3FE) [Code_Near_Call]
; ============================================================================

sub_FFF4B3E8:
  ; XREF IN: 0xFFF3B655(Code_Near_Call), 0xFFF3B663(Code_Near_Call), 0xFFF4B402(Code_Near_Call), 0xFFF4B40C(Code_Near_Call)
  FFF4B3E8  6603              mov.l   #0, r3
  FFF4B3EA  6644              mov.l   #4, r4
loc_FFF4B3EC:
  ; XREF IN: 0xFFF4B3F9(Code_Near_Jump)
  FFF4B3EC  5815              movu.b  [r1], r5
  FFF4B3EE  7555FF            cmp     #-1, r5
  FFF4B3F1  14                beq.s   loc_FFF4B3F5  ; XREF OUT: 0xFFF4B3F5:loc_FFF4B3F5
  FFF4B3F2  6613              mov.l   #1, r3
  FFF4B3F4  0F                bra.s   loc_FFF4B3FB  ; XREF OUT: 0xFFF4B3FB:loc_FFF4B3FB
loc_FFF4B3F5:
  ; XREF IN: 0xFFF4B3F1(Code_Near_Jump)
  FFF4B3F5  6211              add     #1, r1
  FFF4B3F7  6014              sub     #1, r4
  FFF4B3F9  21F3              bne.b   loc_FFF4B3EC  ; XREF OUT: 0xFFF4B3EC:loc_FFF4B3EC
loc_FFF4B3FB:
  ; XREF IN: 0xFFF4B3F4(Code_Near_Jump)
  FFF4B3FB  EF31              mov.l   r3, r1
  FFF4B3FD  02                rts
