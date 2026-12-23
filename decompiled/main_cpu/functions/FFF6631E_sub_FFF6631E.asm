; ============================================================================
; Function: sub_FFF6631E
; Address:  0xFFF6631E - 0xFFF6635F (size=65 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF3D5B3 (sub_FFF3D58B) [Code_Near_Call]
;   <- 0xFFF3D5D4 (sub_FFF3D58B) [Code_Near_Call]
;   <- 0xFFF663BF (sub_FFF6637D) [Code_Near_Call]
;   <- 0xFFF66488 (sub_FFF6637D) [Code_Near_Call]
;   <- 0xFFF6ED4A (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EDC6 (sub_FFF6ED05) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
; ============================================================================

sub_FFF6631E:
  ; XREF IN: 0xFFF3D5B3(Code_Near_Call), 0xFFF3D5D4(Code_Near_Call), 0xFFF663BF(Code_Near_Call), 0xFFF66488(Code_Near_Call), 0xFFF6ED4A(Code_Near_Call), 0xFFF6EDC6(Code_Near_Call)
  FFF6631E  7EA6              push.l  r6
  FFF66320  FB527EDA0000      mov.l   #byte_DA7E, r5  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF66326  6606              mov.l   #0, r6
  FFF66328  F457              btst    #7, [r5].b
  FFF6632A  2127              bne.b   loc_FFF66351  ; XREF OUT: 0xFFF66351:loc_FFF66351
  FFF6632C  F456              btst    #6, [r5].b
  FFF6632E  2123              bne.b   loc_FFF66351  ; XREF OUT: 0xFFF66351:loc_FFF66351
  FFF66330  F455              btst    #5, [r5].b
  FFF66332  211F              bne.b   loc_FFF66351  ; XREF OUT: 0xFFF66351:loc_FFF66351
  FFF66334  F454              btst    #4, [r5].b
  FFF66336  211B              bne.b   loc_FFF66351  ; XREF OUT: 0xFFF66351:loc_FFF66351
  FFF66338  F453              btst    #3, [r5].b
  FFF6633A  2117              bne.b   loc_FFF66351  ; XREF OUT: 0xFFF66351:loc_FFF66351
  FFF6633C  F452              btst    #2, [r5].b
  FFF6633E  2113              bne.b   loc_FFF66351  ; XREF OUT: 0xFFF66351:loc_FFF66351
  FFF66340  F55401            btst    #4, 1[r5].b
  FFF66343  210E              bne.b   loc_FFF66351  ; XREF OUT: 0xFFF66351:loc_FFF66351
  FFF66345  F55201            btst    #2, 1[r5].b
  FFF66348  19                bne.s   loc_FFF66351  ; XREF OUT: 0xFFF66351:loc_FFF66351
  FFF66349  F55101            btst    #1, 1[r5].b
  FFF6634C  1D                bne.s   loc_FFF66351  ; XREF OUT: 0xFFF66351:loc_FFF66351
  FFF6634D  F55001            btst    #0, 1[r5].b
  FFF66350  12                beq.s   loc_FFF6635A  ; XREF OUT: 0xFFF6635A:loc_FFF6635A
loc_FFF66351:
  ; XREF IN: 0xFFF6632A(Code_Near_Jump), 0xFFF6632E(Code_Near_Jump), 0xFFF66332(Code_Near_Jump), 0xFFF66336(Code_Near_Jump), 0xFFF6633A(Code_Near_Jump), 0xFFF6633E(Code_Near_Jump), 0xFFF66343(Code_Near_Jump), 0xFFF66348(Code_Near_Jump), ... (+1)
  FFF66351  057481FD          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF66355  6101              cmp     #0, r1
  FFF66357  1B                bne.s   loc_FFF6635A  ; XREF OUT: 0xFFF6635A:loc_FFF6635A
  FFF66358  6616              mov.l   #1, r6
loc_FFF6635A:
  ; XREF IN: 0xFFF66350(Code_Near_Jump), 0xFFF66357(Code_Near_Jump)
  FFF6635A  EF61              mov.l   r6, r1
  FFF6635C  3F6601            rtsd    #4, r6-r6
