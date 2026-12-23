; ============================================================================
; Function: sub_FFF0F91E
; Address:  0xFFF0F91E - 0xFFF0F940 (size=34 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0F8E9 (sub_FFF0F85A) [Code_Near_Call]
;   <- 0xFFF25FBD (sub_FFF25F88) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
; ============================================================================

sub_FFF0F91E:
  ; XREF IN: 0xFFF0F8E9(Code_Near_Call), 0xFFF25FBD(Code_Near_Call)
  FFF0F91E  7EA6              push.l  r6
  FFF0F920  F51705            btst    #7, 5[r1].b
  FFF0F923  FCDB22            scgeu.l r2
  FFF0F926  B111              movu.b  4[r1], r1
  FFF0F928  6606              mov.l   #0, r6
  FFF0F92A  64F1              and     #0Fh, r1
  FFF0F92C  055BEBFF          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF0F930  6111              cmp     #1, r1
  FFF0F932  17                beq.s   loc_FFF0F939  ; XREF OUT: 0xFFF0F939:loc_FFF0F939
  FFF0F933  6121              cmp     #2, r1
  FFF0F935  14                beq.s   loc_FFF0F939  ; XREF OUT: 0xFFF0F939:loc_FFF0F939
  FFF0F936  6131              cmp     #3, r1
  FFF0F938  1B                bne.s   loc_FFF0F93B  ; XREF OUT: 0xFFF0F93B:loc_FFF0F93B
loc_FFF0F939:
  ; XREF IN: 0xFFF0F932(Code_Near_Jump), 0xFFF0F935(Code_Near_Jump)
  FFF0F939  6616              mov.l   #1, r6
loc_FFF0F93B:
  ; XREF IN: 0xFFF0F938(Code_Near_Jump)
  FFF0F93B  EF61              mov.l   r6, r1
  FFF0F93D  3F6601            rtsd    #4, r6-r6
