; ============================================================================
; Function: sub_FFF58922
; Address:  0xFFF58922 - 0xFFF58946 (size=36 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF58999 (sub_FFF58960) [Code_Near_Call]
;   <- 0xFFF589A4 (sub_FFF58960) [Code_Near_Call]
;   <- 0xFFF589F9 (sub_FFF589CC) [Code_Near_Call]
;   <- 0xFFF58A5F (sub_FFF58A22) [Code_Near_Call]
;   <- 0xFFF58A83 (sub_FFF58A22) [Code_Near_Call]
;   <- 0xFFF58A8E (sub_FFF58A22) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5865A (sub_FFF5865A) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
; ============================================================================

sub_FFF58922:
  ; XREF IN: 0xFFF58999(Code_Near_Call), 0xFFF589A4(Code_Near_Call), 0xFFF589F9(Code_Near_Call), 0xFFF58A5F(Code_Near_Call), 0xFFF58A83(Code_Near_Call), 0xFFF58A8E(Code_Near_Call)
  FFF58922  6E67              pushm   r6-r7
  FFF58924  6040              sub     #4, sp
  FFF58926  EF25              mov.l   r2, r5
  FFF58928  EF16              mov.l   r1, r6
  FFF5892A  EF02              mov.l   sp, r2
  FFF5892C  EF51              mov.l   r5, r1
  FFF5892E  392CFD            bsr.w   sub_FFF5865A  ; XREF OUT: 0xFFF5865A:sub_FFF5865A
  FFF58931  EF17              mov.l   r1, r7
  FFF58933  05200300          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF58937  4717              cmp     r1, r7
  FFF58939  280A              bge.b   loc_FFF58943  ; XREF OUT: 0xFFF58943:loc_FFF58943
  FFF5893B  C40601            mov.b   4+var_4[sp], 1[r6]
  FFF5893E  906F              mov.w   r7, 2[r6]
  FFF58940  F86402            mov.b   #2, [r6]
loc_FFF58943:
  ; XREF IN: 0xFFF58939(Code_Near_Jump)
  FFF58943  3F6703            rtsd    #0Ch, r6-r7
