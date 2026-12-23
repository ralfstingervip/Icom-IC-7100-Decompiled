; ============================================================================
; Function: sub_FFF39E46
; Address:  0xFFF39E46 - 0xFFF39E5C (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF39DBE (sub_FFF39D9D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF39FB2 (sub_FFF39FB2) [Code_Near_Call]
; ============================================================================

sub_FFF39E46:
  ; XREF IN: 0xFFF39DBE(Code_Near_Call)
  FFF39E46  6602              mov.l   #0, r2
  FFF39E48  5B11              movu.b  r1, r1
  FFF39E4A  396801            bsr.w   sub_FFF39FB2  ; XREF OUT: 0xFFF39FB2:sub_FFF39FB2
  FFF39E4D  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39E53  6621              mov.l   #2, r1
  FFF39E55  F55732            btst    #7, 32h[r5].b
  FFF39E58  13                beq.s   loc_FFF39E5B  ; XREF OUT: 0xFFF39E5B:loc_FFF39E5B
  FFF39E59  6611              mov.l   #1, r1
loc_FFF39E5B:
  ; XREF IN: 0xFFF39E58(Code_Near_Jump)
  FFF39E5B  02                rts
