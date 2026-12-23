; ============================================================================
; Function: sub_FFF34970
; Address:  0xFFF34970 - 0xFFF34987 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
; ============================================================================

sub_FFF34970:
  ; XREF IN: 0xFFF7FD90(Data_Offset), 0xFFF7FD9C(Data_Offset)
  FFF34970  7EA6              push.l  r6
  FFF34972  EF16              mov.l   r1, r6
  FFF34974  05270F02          bsr.a   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF34978  6131              cmp     #3, r1
  FFF3497A  1D                bne.s   loc_FFF3497F  ; XREF OUT: 0xFFF3497F:loc_FFF3497F
  FFF3497B  F86403            mov.b   #3, [r6]
  FFF3497E  0C                bra.s   loc_FFF34982  ; XREF OUT: 0xFFF34982:loc_FFF34982
loc_FFF3497F:
  ; XREF IN: 0xFFF3497A(Code_Near_Jump)
  FFF3497F  F86401            mov.b   #1, [r6]
loc_FFF34982:
  ; XREF IN: 0xFFF3497E(Code_Near_Jump)
  FFF34982  6601              mov.l   #0, r1
  FFF34984  3F6601            rtsd    #4, r6-r6
