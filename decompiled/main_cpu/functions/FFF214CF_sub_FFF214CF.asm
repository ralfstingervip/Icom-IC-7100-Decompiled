; ============================================================================
; Function: sub_FFF214CF
; Address:  0xFFF214CF - 0xFFF214F3 (size=36 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF09B41 (sub_FFF09B14) [Code_Near_Call]
;   <- 0xFFF21618 (sub_FFF215E0) [Code_Near_Call]
; ============================================================================

sub_FFF214CF:
  ; XREF IN: 0xFFF09B41(Code_Near_Call), 0xFFF21618(Code_Near_Call)
  FFF214CF  FB42C5B5F9FF      mov.l   #unk_FFF9B5C5, r4  ; XREF OUT: 0xFFF9B5C5:unk_FFF9B5C5
  FFF214D5  5B22              movu.b  r2, r2
  FFF214D7  FEC245            movu.b  [r2, r4], r5
  FFF214DA  7555FF            cmp     #-1, r5
  FFF214DD  2815              bge.b   loc_FFF214F2  ; XREF OUT: 0xFFF214F2:loc_FFF214F2
  FFF214DF  FB429AC10000      mov.l   #byte_C19A, r4  ; XREF OUT: 0x0000C19A:byte_C19A
  FFF214E5  FE0541            mov.b   r1, [r5, r4]
  FFF214E8  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF214EE  F056              bset    #6, [r5].b
  FFF214F0  F054              bset    #4, [r5].b
loc_FFF214F2:
  ; XREF IN: 0xFFF214DD(Code_Near_Jump)
  FFF214F2  02                rts
