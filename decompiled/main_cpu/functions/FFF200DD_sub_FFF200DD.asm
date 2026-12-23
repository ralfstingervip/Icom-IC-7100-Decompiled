; ============================================================================
; Function: sub_FFF200DD
; Address:  0xFFF200DD - 0xFFF200F0 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF200D7 (sub_FFF200B9) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
; ============================================================================

sub_FFF200DD:
  ; XREF IN: 0xFFF200D7(Code_Near_Call), 0xFFF200C6(Data_Offset)
  FFF200DD  6603              mov.l   #0, r3
  FFF200DF  FB22F000F2FF      mov.l   #sub_FFF200F0, r2  ; XREF OUT: 0xFFF200F0:sub_FFF200F0
  FFF200E5  EF34              mov.l   r3, r4
  FFF200E7  66B1              mov.l   #0Bh, r1
  FFF200E9  05840EFF          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
  FFF200ED  6601              mov.l   #0, r1
  FFF200EF  02                rts
