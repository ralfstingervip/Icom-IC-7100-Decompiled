; ============================================================================
; Function: sub_FFF233E4
; Address:  0xFFF233E4 - 0xFFF233F7 (size=19 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
; ============================================================================

sub_FFF233E4:
  ; XREF IN: 0xFFF7F8B4(Data_Offset)
  FFF233E4  0551E9FE          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF233E8  6101              cmp     #0, r1
  FFF233EA  1E                bne.s   loc_FFF233F0  ; XREF OUT: 0xFFF233F0:loc_FFF233F0
  FFF233EB  05848B01          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF233EF  0D                bra.s   loc_FFF233F4  ; XREF OUT: 0xFFF233F4:loc_FFF233F4
loc_FFF233F0:
  ; XREF IN: 0xFFF233EA(Code_Near_Jump)
  FFF233F0  054BE6FE          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
loc_FFF233F4:
  ; XREF IN: 0xFFF233EF(Code_Near_Jump)
  FFF233F4  6641              mov.l   #4, r1
  FFF233F6  02                rts
