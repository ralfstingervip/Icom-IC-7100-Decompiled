; ============================================================================
; Function: sub_FFF3864E
; Address:  0xFFF3864E - 0xFFF3866C (size=30 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4B324 (sub_FFF4B324) [Code_Near_Call]
;   -> 0xFFF4B6F6 (sub_FFF4B6F6) [Code_Near_Call]
; ============================================================================

sub_FFF3864E:
  ; XREF IN: 0xFFF38671(Data_Offset)
  FFF3864E  6E67              pushm   r6-r7
  FFF38650  F81400            mov.b   #0, [r1]
  FFF38653  EF17              mov.l   r1, r7
  FFF38655  05CF2C01          bsr.a   sub_FFF4B324  ; XREF OUT: 0xFFF4B324:sub_FFF4B324
  FFF38659  6606              mov.l   #0, r6
  FFF3865B  6101              cmp     #0, r1
  FFF3865D  1A                bne.s   loc_FFF38667  ; XREF OUT: 0xFFF38667:loc_FFF38667
  FFF3865E  05983001          bsr.a   sub_FFF4B6F6  ; XREF OUT: 0xFFF4B6F6:sub_FFF4B6F6
  FFF38662  F87403            mov.b   #3, [r7]
  FFF38665  6626              mov.l   #2, r6
loc_FFF38667:
  ; XREF IN: 0xFFF3865D(Code_Near_Jump)
  FFF38667  EF61              mov.l   r6, r1
  FFF38669  3F6702            rtsd    #8, r6-r7
