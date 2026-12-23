; ============================================================================
; Function: sub_FFF09CB5
; Address:  0xFFF09CB5 - 0xFFF09CC7 (size=18 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF03794 (sub_FFF03794) [Code_Near_Call]
; ============================================================================

sub_FFF09CB5:
  ; XREF IN: 0xFFF7DBD4(Data_Offset)
  FFF09CB5  7EA6              push.l  r6
  FFF09CB7  05DD9AFF          bsr.a   sub_FFF03794  ; XREF OUT: 0xFFF03794:sub_FFF03794
  FFF09CBB  6626              mov.l   #2, r6
  FFF09CBD  6101              cmp     #0, r1
  FFF09CBF  1B                bne.s   loc_FFF09CC2  ; XREF OUT: 0xFFF09CC2:loc_FFF09CC2
  FFF09CC0  6606              mov.l   #0, r6
loc_FFF09CC2:
  ; XREF IN: 0xFFF09CBF(Code_Near_Jump)
  FFF09CC2  EF61              mov.l   r6, r1
  FFF09CC4  3F6601            rtsd    #4, r6-r6
