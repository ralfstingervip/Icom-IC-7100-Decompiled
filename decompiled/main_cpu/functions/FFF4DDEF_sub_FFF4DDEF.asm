; ============================================================================
; Function: sub_FFF4DDEF
; Address:  0xFFF4DDEF - 0xFFF4DE08 (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0F53C (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF10965 (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF1EB30 (sub_FFF1E125) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF51364 (sub_FFF51364) [Code_Near_Call]
;   -> 0xFFF53DA1 (sub_FFF53DA1) [Code_Near_Call]
; ============================================================================

sub_FFF4DDEF:
  ; XREF IN: 0xFFF0F53C(Code_Near_Call), 0xFFF10965(Code_Near_Call), 0xFFF1EB30(Code_Near_Call)
  FFF4DDEF  7EA6              push.l  r6
  FFF4DDF1  05733500          bsr.a   sub_FFF51364  ; XREF OUT: 0xFFF51364:sub_FFF51364
  FFF4DDF5  6606              mov.l   #0, r6
  FFF4DDF7  6101              cmp     #0, r1
  FFF4DDF9  18                bne.s   loc_FFF4DE01  ; XREF OUT: 0xFFF4DE01:loc_FFF4DE01
  FFF4DDFA  05A75F00          bsr.a   sub_FFF53DA1  ; XREF OUT: 0xFFF53DA1:sub_FFF53DA1
  FFF4DDFE  6101              cmp     #0, r1
  FFF4DE00  13                beq.s   loc_FFF4DE03  ; XREF OUT: 0xFFF4DE03:loc_FFF4DE03
loc_FFF4DE01:
  ; XREF IN: 0xFFF4DDF9(Code_Near_Jump)
  FFF4DE01  6616              mov.l   #1, r6
loc_FFF4DE03:
  ; XREF IN: 0xFFF4DE00(Code_Near_Jump)
  FFF4DE03  EF61              mov.l   r6, r1
  FFF4DE05  3F6601            rtsd    #4, r6-r6
