; ============================================================================
; Function: sub_FFF4DD55
; Address:  0xFFF4DD55 - 0xFFF4DD8B (size=54 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4E949 (sub_FFF4E93D) [Code_Near_Call]
;   <- 0xFFF4E9CA (sub_FFF4E93D) [Code_Near_Call]
; ============================================================================

sub_FFF4DD55:
  ; XREF IN: 0xFFF4E949(Code_Near_Call), 0xFFF4E9CA(Code_Near_Call)
  FFF4DD55  FB527CDA0000      mov.l   #byte_DA7C, r5  ; XREF OUT: 0x0000DA7C:byte_DA7C
  FFF4DD5B  6601              mov.l   #0, r1
  FFF4DD5D  F457              btst    #7, [r5].b
  FFF4DD5F  2129              bne.b   loc_FFF4DD88  ; XREF OUT: 0xFFF4DD88:loc_FFF4DD88
  FFF4DD61  F456              btst    #6, [r5].b
  FFF4DD63  2125              bne.b   loc_FFF4DD88  ; XREF OUT: 0xFFF4DD88:loc_FFF4DD88
  FFF4DD65  F453              btst    #3, [r5].b
  FFF4DD67  2121              bne.b   loc_FFF4DD88  ; XREF OUT: 0xFFF4DD88:loc_FFF4DD88
  FFF4DD69  F452              btst    #2, [r5].b
  FFF4DD6B  211D              bne.b   loc_FFF4DD88  ; XREF OUT: 0xFFF4DD88:loc_FFF4DD88
  FFF4DD6D  F55701            btst    #7, 1[r5].b
  FFF4DD70  2118              bne.b   loc_FFF4DD88  ; XREF OUT: 0xFFF4DD88:loc_FFF4DD88
  FFF4DD72  F55501            btst    #5, 1[r5].b
  FFF4DD75  2113              bne.b   loc_FFF4DD88  ; XREF OUT: 0xFFF4DD88:loc_FFF4DD88
  FFF4DD77  F55401            btst    #4, 1[r5].b
  FFF4DD7A  210E              bne.b   loc_FFF4DD88  ; XREF OUT: 0xFFF4DD88:loc_FFF4DD88
  FFF4DD7C  F55301            btst    #3, 1[r5].b
  FFF4DD7F  19                bne.s   loc_FFF4DD88  ; XREF OUT: 0xFFF4DD88:loc_FFF4DD88
  FFF4DD80  F55201            btst    #2, 1[r5].b
  FFF4DD83  1D                bne.s   loc_FFF4DD88  ; XREF OUT: 0xFFF4DD88:loc_FFF4DD88
  FFF4DD84  F55101            btst    #1, 1[r5].b
  FFF4DD87  13                beq.s   loc_FFF4DD8A  ; XREF OUT: 0xFFF4DD8A:loc_FFF4DD8A
loc_FFF4DD88:
  ; XREF IN: 0xFFF4DD5F(Code_Near_Jump), 0xFFF4DD63(Code_Near_Jump), 0xFFF4DD67(Code_Near_Jump), 0xFFF4DD6B(Code_Near_Jump), 0xFFF4DD70(Code_Near_Jump), 0xFFF4DD75(Code_Near_Jump), 0xFFF4DD7A(Code_Near_Jump), 0xFFF4DD7F(Code_Near_Jump), ... (+1)
  FFF4DD88  6611              mov.l   #1, r1
loc_FFF4DD8A:
  ; XREF IN: 0xFFF4DD87(Code_Near_Jump)
  FFF4DD8A  02                rts
