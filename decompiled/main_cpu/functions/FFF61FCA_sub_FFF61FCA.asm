; ============================================================================
; Function: sub_FFF61FCA
; Address:  0xFFF61FCA - 0xFFF61FDE (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF62297 (sub_FFF62277) [Code_Near_Call]
; ============================================================================

sub_FFF61FCA:
  ; XREF IN: 0xFFF62297(Code_Near_Call)
  FFF61FCA  5B22              movu.b  r2, r2
  FFF61FCC  FB42B5F0F9FF      mov.l   #aRx_3, r4; "RX"  ; XREF OUT: 0xFFF9F0B5:aRx_3
  FFF61FD2  6102              cmp     #0, r2
  FFF61FD4  17                beq.s   loc_FFF61FDB  ; XREF OUT: 0xFFF61FDB:loc_FFF61FDB
  FFF61FD5  FB42B2F0F9FF      mov.l   #aTx_0, r4; "TX"  ; XREF OUT: 0xFFF9F0B2:aTx_0
loc_FFF61FDB:
  ; XREF IN: 0xFFF61FD4(Code_Near_Jump)
  FFF61FDB  D041              mov.w   [r4], [r1]
  FFF61FDD  02                rts
