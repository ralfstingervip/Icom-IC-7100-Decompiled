; ============================================================================
; Function: sub_FFF3891B
; Address:  0xFFF3891B - 0xFFF3893B (size=32 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF53762 (sub_FFF53762) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF3891B:
  ; XREF IN: 0xFFF80ACC(Data_Offset)
  FFF3891B  7EA6              push.l  r6
  FFF3891D  EF16              mov.l   r1, r6
  FFF3891F  0543AE01          bsr.a   sub_FFF53762  ; XREF OUT: 0xFFF53762:sub_FFF53762
  FFF38923  6101              cmp     #0, r1
  FFF38925  1D                bne.s   loc_FFF3892A  ; XREF OUT: 0xFFF3892A:loc_FFF3892A
  FFF38926  F86400            mov.b   #0, [r6]
  FFF38929  0C                bra.s   loc_FFF3892D  ; XREF OUT: 0xFFF3892D:loc_FFF3892D
loc_FFF3892A:
  ; XREF IN: 0xFFF38925(Code_Near_Jump)
  FFF3892A  F86402            mov.b   #2, [r6]
loc_FFF3892D:
  ; XREF IN: 0xFFF38929(Code_Near_Jump)
  FFF3892D  FB121789F3FF      mov.l   #sub_FFF38917, r1  ; XREF OUT: 0xFFF38917:sub_FFF38917
  FFF38933  3929EC            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38936  6611              mov.l   #1, r1
  FFF38938  3F6601            rtsd    #4, r6-r6
