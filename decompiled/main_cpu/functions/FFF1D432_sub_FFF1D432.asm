; ============================================================================
; Function: sub_FFF1D432
; Address:  0xFFF1D432 - 0xFFF1D455 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28EB2 (sub_FFF28C7C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0C01C (sub_FFF0C01C) [Code_Near_Call]
;   -> 0xFFF1CF3E (sub_FFF1CF3E) [Code_Near_Jump]
; ============================================================================

sub_FFF1D432:
  ; XREF IN: 0xFFF28EB2(Code_Near_Call)
  FFF1D432  FB423A8A0000      mov.l   #byte_8A3A, r4  ; XREF OUT: 0x00008A3A:byte_8A3A
  FFF1D438  5845              movu.b  [r4], r5
  FFF1D43A  6105              cmp     #0, r5
  FFF1D43C  2018              beq.b   loc_FFF1D454  ; XREF OUT: 0xFFF1D454:loc_FFF1D454
  FFF1D43E  05DEEBFE          bsr.a   sub_FFF0C01C  ; XREF OUT: 0xFFF0C01C:sub_FFF0C01C
  FFF1D442  6101              cmp     #0, r1
  FFF1D444  2110              bne.b   loc_FFF1D454  ; XREF OUT: 0xFFF1D454:loc_FFF1D454
  FFF1D446  FB423A8A0000      mov.l   #byte_8A3A, r4  ; XREF OUT: 0x00008A3A:byte_8A3A
  FFF1D44C  F84400            mov.b   #0, [r4]
  FFF1D44F  6611              mov.l   #1, r1
  FFF1D451  38EDFA            bra.w   sub_FFF1CF3E  ; XREF OUT: 0xFFF1CF3E:sub_FFF1CF3E
loc_FFF1D454:
  ; XREF IN: 0xFFF1D43C(Code_Near_Jump), 0xFFF1D444(Code_Near_Jump)
  FFF1D454  02                rts
