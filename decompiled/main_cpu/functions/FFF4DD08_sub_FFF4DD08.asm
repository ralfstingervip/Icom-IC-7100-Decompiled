; ============================================================================
; Function: sub_FFF4DD08
; Address:  0xFFF4DD08 - 0xFFF4DD34 (size=44 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF41554 (sub_FFF41339) [Code_Near_Call]
;   <- 0xFFF4EA1D (sub_FFF4E93D) [Code_Near_Call]
; ============================================================================

sub_FFF4DD08:
  ; XREF IN: 0xFFF41554(Code_Near_Call), 0xFFF4EA1D(Code_Near_Call)
  FFF4DD08  FB527EDA0000      mov.l   #byte_DA7E, r5  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF4DD0E  6601              mov.l   #0, r1
  FFF4DD10  F457              btst    #7, [r5].b
  FFF4DD12  211F              bne.b   loc_FFF4DD31  ; XREF OUT: 0xFFF4DD31:loc_FFF4DD31
  FFF4DD14  F456              btst    #6, [r5].b
  FFF4DD16  211B              bne.b   loc_FFF4DD31  ; XREF OUT: 0xFFF4DD31:loc_FFF4DD31
  FFF4DD18  F453              btst    #3, [r5].b
  FFF4DD1A  2117              bne.b   loc_FFF4DD31  ; XREF OUT: 0xFFF4DD31:loc_FFF4DD31
  FFF4DD1C  F452              btst    #2, [r5].b
  FFF4DD1E  2113              bne.b   loc_FFF4DD31  ; XREF OUT: 0xFFF4DD31:loc_FFF4DD31
  FFF4DD20  F55701            btst    #7, 1[r5].b
  FFF4DD23  210E              bne.b   loc_FFF4DD31  ; XREF OUT: 0xFFF4DD31:loc_FFF4DD31
  FFF4DD25  F55401            btst    #4, 1[r5].b
  FFF4DD28  19                bne.s   loc_FFF4DD31  ; XREF OUT: 0xFFF4DD31:loc_FFF4DD31
  FFF4DD29  F55201            btst    #2, 1[r5].b
  FFF4DD2C  1D                bne.s   loc_FFF4DD31  ; XREF OUT: 0xFFF4DD31:loc_FFF4DD31
  FFF4DD2D  F55101            btst    #1, 1[r5].b
  FFF4DD30  13                beq.s   loc_FFF4DD33  ; XREF OUT: 0xFFF4DD33:loc_FFF4DD33
loc_FFF4DD31:
  ; XREF IN: 0xFFF4DD12(Code_Near_Jump), 0xFFF4DD16(Code_Near_Jump), 0xFFF4DD1A(Code_Near_Jump), 0xFFF4DD1E(Code_Near_Jump), 0xFFF4DD23(Code_Near_Jump), 0xFFF4DD28(Code_Near_Jump), 0xFFF4DD2C(Code_Near_Jump)
  FFF4DD31  6611              mov.l   #1, r1
loc_FFF4DD33:
  ; XREF IN: 0xFFF4DD30(Code_Near_Jump)
  FFF4DD33  02                rts
