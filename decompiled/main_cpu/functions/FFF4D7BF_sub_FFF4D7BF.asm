; ============================================================================
; Function: sub_FFF4D7BF
; Address:  0xFFF4D7BF - 0xFFF4D7DF (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF262DC (sub_FFF261D8) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF57435 (sub_FFF57435) [Code_Near_Call]
;   -> 0xFFF57451 (sub_FFF57451) [Code_Near_Call]
; ============================================================================

sub_FFF4D7BF:
  ; XREF IN: 0xFFF262DC(Code_Near_Call)
  FFF4D7BF  05469C00          bsr.a   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF4D7C3  6101              cmp     #0, r1
  FFF4D7C5  11                beq.s   loc_FFF4D7CE  ; XREF OUT: 0xFFF4D7CE:loc_FFF4D7CE
  FFF4D7C6  6111              cmp     #1, r1
  FFF4D7C8  16                beq.s   loc_FFF4D7CE  ; XREF OUT: 0xFFF4D7CE:loc_FFF4D7CE
  FFF4D7C9  6121              cmp     #2, r1
  FFF4D7CB  10                beq.s   loc_FFF4D7D3  ; XREF OUT: 0xFFF4D7D3:loc_FFF4D7D3
  FFF4D7CC  2E0E              bra.b   loc_FFF4D7DA  ; XREF OUT: 0xFFF4D7DA:loc_FFF4D7DA
loc_FFF4D7CE:
  ; XREF IN: 0xFFF4D7C5(Code_Near_Jump), 0xFFF4D7C8(Code_Near_Jump)
  FFF4D7CE  05679C00          bsr.a   sub_FFF57435  ; XREF OUT: 0xFFF57435:sub_FFF57435
  FFF4D7D2  0D                bra.s   loc_FFF4D7D7  ; XREF OUT: 0xFFF4D7D7:loc_FFF4D7D7
loc_FFF4D7D3:
  ; XREF IN: 0xFFF4D7CB(Code_Near_Jump)
  FFF4D7D3  057E9C00          bsr.a   sub_FFF57451  ; XREF OUT: 0xFFF57451:sub_FFF57451
loc_FFF4D7D7:
  ; XREF IN: 0xFFF4D7D2(Code_Near_Jump)
  FFF4D7D7  EF15              mov.l   r1, r5
  FFF4D7D9  0B                bra.s   loc_FFF4D7DC  ; XREF OUT: 0xFFF4D7DC:loc_FFF4D7DC
loc_FFF4D7DA:
  ; XREF IN: 0xFFF4D7CC(Code_Near_Jump)
  FFF4D7DA  6605              mov.l   #0, r5
loc_FFF4D7DC:
  ; XREF IN: 0xFFF4D7D9(Code_Near_Jump)
  FFF4D7DC  EF51              mov.l   r5, r1
  FFF4D7DE  02                rts
