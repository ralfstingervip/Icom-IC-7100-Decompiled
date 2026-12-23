; ============================================================================
; Function: sub_FFF232FD
; Address:  0xFFF232FD - 0xFFF23307 (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF39D9B (sub_FFF39D9B) [Code_Near_Call]
; ============================================================================

sub_FFF232FD:
  ; XREF IN: 0xFFF23280(Data_Offset)
  FFF232FD  059E6A01          bsr.a   sub_FFF39D9B  ; XREF OUT: 0xFFF39D9B:sub_FFF39D9B
  FFF23301  6111              cmp     #1, r1
  FFF23303  1B                bne.s   loc_FFF23306  ; XREF OUT: 0xFFF23306:loc_FFF23306
  FFF23304  6601              mov.l   #0, r1
loc_FFF23306:
  ; XREF IN: 0xFFF23303(Code_Near_Jump)
  FFF23306  02                rts
