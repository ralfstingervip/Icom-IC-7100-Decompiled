; ============================================================================
; Function: sub_FFF1EE5B
; Address:  0xFFF1EE5B - 0xFFF1EE74 (size=25 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF24565 (sub_FFF24565) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1EE5B:
  ; XREF IN: 0xFFF1EE30(Data_Offset)
  FFF1EE5B  7EA6              push.l  r6
  FFF1EE5D  390857            bsr.w   sub_FFF24565  ; XREF OUT: 0xFFF24565:sub_FFF24565
  FFF1EE60  6646              mov.l   #4, r6
  FFF1EE62  6101              cmp     #0, r1
  FFF1EE64  14                beq.s   loc_FFF1EE68  ; XREF OUT: 0xFFF1EE68:loc_FFF1EE68
  FFF1EE65  6626              mov.l   #2, r6
  FFF1EE67  08                bra.s   loc_FFF1EE6F  ; XREF OUT: 0xFFF1EE6F:loc_FFF1EE6F
loc_FFF1EE68:
  ; XREF IN: 0xFFF1EE64(Code_Near_Jump)
  FFF1EE68  75411C            mov.l   #1Ch, r1
  FFF1EE6B  0582D201          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF1EE6F:
  ; XREF IN: 0xFFF1EE67(Code_Near_Jump)
  FFF1EE6F  EF61              mov.l   r6, r1
  FFF1EE71  3F6601            rtsd    #4, r6-r6
