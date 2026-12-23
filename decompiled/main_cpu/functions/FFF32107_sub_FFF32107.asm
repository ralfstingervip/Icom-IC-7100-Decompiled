; ============================================================================
; Function: sub_FFF32107
; Address:  0xFFF32107 - 0xFFF32117 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F42C (sub_FFF2F3DC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3207C (sub_FFF3207C) [Code_Near_Call]
; ============================================================================

sub_FFF32107:
  ; XREF IN: 0xFFF2F42C(Code_Near_Call)
  FFF32107  7EA2              push.l  r2
  FFF32109  EF14              mov.l   r1, r4
  FFF3210B  711201            add     #1, r1, r2
  FFF3210E  6643              mov.l   #4, r3
  FFF32110  6601              mov.l   #0, r1
  FFF32112  396AFF            bsr.w   sub_FFF3207C  ; XREF OUT: 0xFFF3207C:sub_FFF3207C
  FFF32115  6701              rtsd    #1
