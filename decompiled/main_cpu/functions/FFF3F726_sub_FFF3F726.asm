; ============================================================================
; Function: sub_FFF3F726
; Address:  0xFFF3F726 - 0xFFF3F752 (size=44 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF19132 (sub_FFF190F0) [Code_Near_Call]
;   <- 0xFFF3F3E0 (sub_FFF3F28A) [Code_Near_Call]
;   <- 0xFFF434F7 (sub_FFF434CD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29BAE (sub_FFF29BAE) [Code_Near_Call]
; ============================================================================

sub_FFF3F726:
  ; XREF IN: 0xFFF19132(Code_Near_Call), 0xFFF3F3E0(Code_Near_Call), 0xFFF434F7(Code_Near_Call)
  FFF3F726  5B11              movu.b  r1, r1
  FFF3F728  755117            cmp     #17h, r1
  FFF3F72B  2819              bge.b   loc_FFF3F744  ; XREF OUT: 0xFFF3F744:loc_FFF3F744
  FFF3F72D  755112            cmp     #12h, r1
  FFF3F730  291F              blt.b   loc_FFF3F74F  ; XREF OUT: 0xFFF3F74F:loc_FFF3F74F
  FFF3F732  755116            cmp     #16h, r1
  FFF3F735  290C              blt.b   loc_FFF3F741  ; XREF OUT: 0xFFF3F741:loc_FFF3F741
  FFF3F737  0577A4FE          bsr.a   sub_FFF29BAE  ; XREF OUT: 0xFFF29BAE:sub_FFF29BAE
  FFF3F73B  6101              cmp     #0, r1
  FFF3F73D  14                beq.s   loc_FFF3F741  ; XREF OUT: 0xFFF3F741:loc_FFF3F741
  FFF3F73E  6621              mov.l   #2, r1
  FFF3F740  02                rts
loc_FFF3F741:
  ; XREF IN: 0xFFF3F735(Code_Near_Jump), 0xFFF3F73D(Code_Near_Jump)
  FFF3F741  6611              mov.l   #1, r1
  FFF3F743  02                rts
loc_FFF3F744:
  ; XREF IN: 0xFFF3F72B(Code_Near_Jump)
  FFF3F744  75511C            cmp     #1Ch, r1
  FFF3F747  2805              bge.b   loc_FFF3F74C  ; XREF OUT: 0xFFF3F74C:loc_FFF3F74C
  FFF3F749  6631              mov.l   #3, r1
  FFF3F74B  02                rts
loc_FFF3F74C:
  ; XREF IN: 0xFFF3F747(Code_Near_Jump)
  FFF3F74C  6641              mov.l   #4, r1
  FFF3F74E  02                rts
loc_FFF3F74F:
  ; XREF IN: 0xFFF3F730(Code_Near_Jump)
  FFF3F74F  6601              mov.l   #0, r1
  FFF3F751  02                rts
