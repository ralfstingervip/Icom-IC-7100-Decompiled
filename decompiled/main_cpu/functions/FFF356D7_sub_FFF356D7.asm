; ============================================================================
; Function: sub_FFF356D7
; Address:  0xFFF356D7 - 0xFFF356EF (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3563C (sub_FFF3563C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF125D9 (sub_FFF125D9) [Code_Near_Call]
; ============================================================================

sub_FFF356D7:
  ; XREF IN: 0xFFF3563C(Code_Near_Call)
  FFF356D7  7EA6              push.l  r6
  FFF356D9  0500CFFD          bsr.a   sub_FFF125D9  ; XREF OUT: 0xFFF125D9:sub_FFF125D9
  FFF356DD  6606              mov.l   #0, r6
  FFF356DF  6101              cmp     #0, r1
  FFF356E1  11                beq.s   loc_FFF356EA  ; XREF OUT: 0xFFF356EA:loc_FFF356EA
  FFF356E2  FB522C040000      mov.l   #byte_42C, r5  ; XREF OUT: 0x0000042C:byte_42C
  FFF356E8  B25E              movu.b  9[r5], r6
loc_FFF356EA:
  ; XREF IN: 0xFFF356E1(Code_Near_Jump)
  FFF356EA  5F61              movu.w  r6, r1
  FFF356EC  3F6601            rtsd    #4, r6-r6
