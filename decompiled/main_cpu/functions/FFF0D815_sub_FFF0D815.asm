; ============================================================================
; Function: sub_FFF0D815
; Address:  0xFFF0D815 - 0xFFF0D836 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0DE63 (sub_FFF0C94B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0C488 (sub_FFF0C488) [Code_Near_Call]
; ============================================================================

sub_FFF0D815:
  ; XREF IN: 0xFFF0DE63(Code_Near_Call)
  FFF0D815  5B23              movu.b  r2, r3
  FFF0D817  713505            add     #5, r3, r5
  FFF0D81A  EF14              mov.l   r1, r4
  FFF0D81C  5B55              movu.b  r5, r5
  FFF0D81E  FB22FC030000      mov.l   #byte_3FC, r2  ; XREF OUT: 0x000003FC:byte_3FC
  FFF0D824  E325              mov.l   r5, [r2]
  FFF0D826  FB12D08A0000      mov.l   #byte_8AD0, r1  ; XREF OUT: 0x00008AD0:byte_8AD0
  FFF0D82C  EF42              mov.l   r4, r2
  FFF0D82E  7F8F              smovf
  FFF0D830  3958EC            bsr.w   sub_FFF0C488  ; XREF OUT: 0xFFF0C488:sub_FFF0C488
  FFF0D833  6601              mov.l   #0, r1
  FFF0D835  02                rts
