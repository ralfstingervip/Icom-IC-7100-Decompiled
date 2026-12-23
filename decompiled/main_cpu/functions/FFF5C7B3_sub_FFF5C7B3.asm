; ============================================================================
; Function: sub_FFF5C7B3
; Address:  0xFFF5C7B3 - 0xFFF5C7D2 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E2B (sub_FFF28C7C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CBE (sub_FFF35CBE) [Code_Near_Call]
;   -> 0xFFF35CCF (sub_FFF35CCF) [Code_Near_Jump]
; ============================================================================

sub_FFF5C7B3:
  ; XREF IN: 0xFFF28E2B(Code_Near_Call)
  FFF5C7B3  6631              mov.l   #3, r1
  FFF5C7B5  050995FD          bsr.a   sub_FFF35CBE  ; XREF OUT: 0xFFF35CBE:sub_FFF35CBE
  FFF5C7B9  6101              cmp     #0, r1
  FFF5C7BB  2016              beq.b   loc_FFF5C7D1  ; XREF OUT: 0xFFF5C7D1:loc_FFF5C7D1
  FFF5C7BD  FB4225150100      mov.l   #byte_11525, r4  ; XREF OUT: 0x00011525:byte_11525
  FFF5C7C3  5845              movu.b  [r4], r5
  FFF5C7C5  6105              cmp     #0, r5
  FFF5C7C7  12                beq.s   loc_FFF5C7D1  ; XREF OUT: 0xFFF5C7D1:loc_FFF5C7D1
  FFF5C7C8  F84400            mov.b   #0, [r4]
  FFF5C7CB  6631              mov.l   #3, r1
  FFF5C7CD  040295FD          bra.a   sub_FFF35CCF  ; XREF OUT: 0xFFF35CCF:sub_FFF35CCF
loc_FFF5C7D1:
  ; XREF IN: 0xFFF5C7BB(Code_Near_Jump), 0xFFF5C7C7(Code_Near_Jump)
  FFF5C7D1  02                rts
