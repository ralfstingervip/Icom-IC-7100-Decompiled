; ============================================================================
; Function: sub_FFF1FDE8
; Address:  0xFFF1FDE8 - 0xFFF1FDF3 (size=11 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6BF5C (sub_FFF6BF5C) [Code_Near_Call]
;   -> 0xFFF65F8D (sub_FFF65F8D) [Code_Near_Call]
; ============================================================================

sub_FFF1FDE8:
  ; XREF IN: 0xFFF1FDD1(Data_Offset)
  FFF1FDE8  0574C104          bsr.a   sub_FFF6BF5C  ; XREF OUT: 0xFFF6BF5C:sub_FFF6BF5C
  FFF1FDEC  05A16104          bsr.a   sub_FFF65F8D  ; XREF OUT: 0xFFF65F8D:sub_FFF65F8D
  FFF1FDF0  6601              mov.l   #0, r1
  FFF1FDF2  02                rts
