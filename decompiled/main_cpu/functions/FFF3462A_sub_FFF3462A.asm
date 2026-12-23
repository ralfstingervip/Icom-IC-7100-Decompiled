; ============================================================================
; Function: sub_FFF3462A
; Address:  0xFFF3462A - 0xFFF3463A (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF3462A:
  ; XREF IN: 0xFFF7FC54(Data_Offset)
  FFF3462A  6603              mov.l   #0, r3
  FFF3462C  FB221A46F3FF      mov.l   #sub_FFF3461A, r2  ; XREF OUT: 0xFFF3461A:sub_FFF3461A
  FFF34632  EF34              mov.l   r3, r4
  FFF34634  6691              mov.l   #9, r1
  FFF34636  0437C9FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
