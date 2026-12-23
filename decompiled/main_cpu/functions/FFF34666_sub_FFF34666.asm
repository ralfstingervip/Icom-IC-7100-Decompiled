; ============================================================================
; Function: sub_FFF34666
; Address:  0xFFF34666 - 0xFFF34676 (size=16 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF34666:
  ; XREF IN: 0xFFF7FC6C(Data_Offset)
  FFF34666  6603              mov.l   #0, r3
  FFF34668  FB227C46F3FF      mov.l   #sub_FFF3467C, r2  ; XREF OUT: 0xFFF3467C:sub_FFF3467C
  FFF3466E  EF34              mov.l   r3, r4
  FFF34670  66C1              mov.l   #0Ch, r1
  FFF34672  04FBC8FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
