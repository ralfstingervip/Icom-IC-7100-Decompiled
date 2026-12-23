; ============================================================================
; Function: sub_FFF6AA4A
; Address:  0xFFF6AA4A - 0xFFF6AA7B (size=49 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF6B365 (sub_FFF6B365) [Code_Near_Call]
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF6B337 (sub_FFF6B337) [Code_Near_Call]
;   -> 0xFFF6872F (sub_FFF6872F) [Code_Near_Call]
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
; ============================================================================

sub_FFF6AA4A:
  ; XREF IN: 0xFFF7FB20(Data_Offset)
  FFF6AA4A  7EA6              push.l  r6
  FFF6AA4C  EF16              mov.l   r1, r6
  FFF6AA4E  6641              mov.l   #4, r1
  FFF6AA50  391509            bsr.w   sub_FFF6B365  ; XREF OUT: 0xFFF6B365:sub_FFF6B365
  FFF6AA53  396D09            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6AA56  6101              cmp     #0, r1
  FFF6AA58  211B              bne.b   loc_FFF6AA73  ; XREF OUT: 0xFFF6AA73:loc_FFF6AA73
  FFF6AA5A  39DD08            bsr.w   sub_FFF6B337  ; XREF OUT: 0xFFF6B337:sub_FFF6B337
  FFF6AA5D  6101              cmp     #0, r1
  FFF6AA5F  2114              bne.b   loc_FFF6AA73  ; XREF OUT: 0xFFF6AA73:loc_FFF6AA73
  FFF6AA61  05CEDCFF          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF6AA65  6101              cmp     #0, r1
  FFF6AA67  10                beq.s   loc_FFF6AA6F  ; XREF OUT: 0xFFF6AA6F:loc_FFF6AA6F
  FFF6AA68  05769BFD          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF6AA6C  6101              cmp     #0, r1
  FFF6AA6E  1D                bne.s   loc_FFF6AA73  ; XREF OUT: 0xFFF6AA73:loc_FFF6AA73
loc_FFF6AA6F:
  ; XREF IN: 0xFFF6AA67(Code_Near_Jump)
  FFF6AA6F  F86401            mov.b   #1, [r6]
  FFF6AA72  0C                bra.s   loc_FFF6AA76  ; XREF OUT: 0xFFF6AA76:loc_FFF6AA76
loc_FFF6AA73:
  ; XREF IN: 0xFFF6AA58(Code_Near_Jump), 0xFFF6AA5F(Code_Near_Jump), 0xFFF6AA6E(Code_Near_Jump)
  FFF6AA73  F86402            mov.b   #2, [r6]
loc_FFF6AA76:
  ; XREF IN: 0xFFF6AA72(Code_Near_Jump)
  FFF6AA76  6601              mov.l   #0, r1
  FFF6AA78  3F6601            rtsd    #4, r6-r6
