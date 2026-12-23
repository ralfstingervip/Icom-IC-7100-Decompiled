; ============================================================================
; Function: sub_FFF38B8F
; Address:  0xFFF38B8F - 0xFFF38BA6 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF5322B (sub_FFF5322B) [Code_Near_Call]
; ============================================================================

sub_FFF38B8F:
  ; XREF IN: 0xFFF38BDB(Data_Offset)
  FFF38B8F  6E67              pushm   r6-r7
  FFF38B91  EF17              mov.l   r1, r7
  FFF38B93  0598A601          bsr.a   sub_FFF5322B  ; XREF OUT: 0xFFF5322B:sub_FFF5322B
  FFF38B97  6626              mov.l   #2, r6
  FFF38B99  6101              cmp     #0, r1
  FFF38B9B  16                beq.s   loc_FFF38BA1  ; XREF OUT: 0xFFF38BA1:loc_FFF38BA1
  FFF38B9C  F87400            mov.b   #0, [r7]
  FFF38B9F  6616              mov.l   #1, r6
loc_FFF38BA1:
  ; XREF IN: 0xFFF38B9B(Code_Near_Jump)
  FFF38BA1  EF61              mov.l   r6, r1
  FFF38BA3  3F6702            rtsd    #8, r6-r7
