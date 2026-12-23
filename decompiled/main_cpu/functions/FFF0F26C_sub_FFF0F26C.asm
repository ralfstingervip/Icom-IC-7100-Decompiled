; ============================================================================
; Function: sub_FFF0F26C
; Address:  0xFFF0F26C - 0xFFF0F282 (size=22 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF0F189 (sub_FFF0F189) [Code_Near_Call]
;   -> 0xFFF0F1BF (sub_FFF0F1BF) [Code_Near_Call]
;   -> 0xFFF0EC41 (sub_FFF0EC41) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; ============================================================================

sub_FFF0F26C:
  ; XREF IN: 0xFFF0F22F(Data_Offset)
  FFF0F26C  391DFF            bsr.w   sub_FFF0F189  ; XREF OUT: 0xFFF0F189:sub_FFF0F189
  FFF0F26F  6101              cmp     #0, r1
  FFF0F271  12                beq.s   loc_FFF0F27B  ; XREF OUT: 0xFFF0F27B:loc_FFF0F27B
  FFF0F272  394DFF            bsr.w   sub_FFF0F1BF  ; XREF OUT: 0xFFF0F1BF:sub_FFF0F1BF
  FFF0F275  6101              cmp     #0, r1
  FFF0F277  14                beq.s   loc_FFF0F27B  ; XREF OUT: 0xFFF0F27B:loc_FFF0F27B
  FFF0F278  39C9F9            bsr.w   sub_FFF0EC41  ; XREF OUT: 0xFFF0EC41:sub_FFF0EC41
loc_FFF0F27B:
  ; XREF IN: 0xFFF0F271(Code_Near_Jump), 0xFFF0F277(Code_Near_Jump)
  FFF0F27B  05F4CC02          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF0F27F  6601              mov.l   #0, r1
  FFF0F281  02                rts
