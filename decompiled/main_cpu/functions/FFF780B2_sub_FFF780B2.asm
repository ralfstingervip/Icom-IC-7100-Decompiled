; ============================================================================
; Function: sub_FFF780B2
; Address:  0xFFF780B2 - 0xFFF78105 (size=83 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF7812F (sub_FFF78105) [Code_Near_Call]
;   <- 0xFFF7845B (sub_FFF78395) [Code_Near_Call]
; ============================================================================

sub_FFF780B2:
  ; XREF IN: 0xFFF780ED(Code_Near_Call), 0xFFF7812F(Code_Near_Call), 0xFFF7845B(Code_Near_Call)
  FFF780B2  6E69              pushm   r6-r9
  FFF780B4  EF29              mov.l   r2, r9
  FFF780B6  FDA426            shar    #4, r2, r6
  FFF780B9  77290FFF00        and     #0FF0Fh, r9
  FFF780BE  64F6              and     #0Fh, r6
  FFF780C0  EF28              mov.l   r2, r8
  FFF780C2  EF17              mov.l   r1, r7
loc_FFF780C4:
  ; XREF IN: 0xFFF780F6(Code_Near_Jump)
  FFF780C4  6107              cmp     #0, r7
  FFF780C6  2037              beq.b   loc_FFF780FD  ; XREF OUT: 0xFFF780FD:loc_FFF780FD
  FFF780C8  EC74              mov.l   [r7], r4
  FFF780CA  4784              cmp     r8, r4
  FFF780CC  202C              beq.b   loc_FFF780F8  ; XREF OUT: 0xFFF780F8:loc_FFF780F8
  FFF780CE  EF45              mov.l   r4, r5
  FFF780D0  77250FFF00        and     #0FF0Fh, r5
  FFF780D5  4795              cmp     r9, r5
  FFF780D7  210F              bne.b   loc_FFF780E6  ; XREF OUT: 0xFFF780E6:loc_FFF780E6
  FFF780D9  FDA445            shar    #4, r4, r5
  FFF780DC  64F5              and     #0Fh, r5
  FFF780DE  61F5              cmp     #0Fh, r5
  FFF780E0  2018              beq.b   loc_FFF780F8  ; XREF OUT: 0xFFF780F8:loc_FFF780F8
  FFF780E2  61F6              cmp     #0Fh, r6
  FFF780E4  2014              beq.b   loc_FFF780F8  ; XREF OUT: 0xFFF780F8:loc_FFF780F8
loc_FFF780E6:
  ; XREF IN: 0xFFF780D7(Code_Near_Jump)
  FFF780E6  A9F1              mov.l   18h[r7], r1
  FFF780E8  6101              cmp     #0, r1
  FFF780EA  12                beq.s   loc_FFF780F4  ; XREF OUT: 0xFFF780F4:loc_FFF780F4
  FFF780EB  EF82              mov.l   r8, r2
  FFF780ED  39C5FF            bsr.w   sub_FFF780B2  ; XREF OUT: 0xFFF780B2:sub_FFF780B2
  FFF780F0  6101              cmp     #0, r1
  FFF780F2  2110              bne.b   loc_FFF78102  ; XREF OUT: 0xFFF78102:loc_FFF78102
loc_FFF780F4:
  ; XREF IN: 0xFFF780EA(Code_Near_Jump)
  FFF780F4  A9FF              mov.l   1Ch[r7], r7
  FFF780F6  2ECE              bra.b   loc_FFF780C4  ; XREF OUT: 0xFFF780C4:loc_FFF780C4
loc_FFF780F8:
  ; XREF IN: 0xFFF780CC(Code_Near_Jump), 0xFFF780E0(Code_Near_Jump), 0xFFF780E4(Code_Near_Jump)
  FFF780F8  6611              mov.l   #1, r1
  FFF780FA  3F6904            rtsd    #10h, r6-r9
loc_FFF780FD:
  ; XREF IN: 0xFFF780C6(Code_Near_Jump)
  FFF780FD  6601              mov.l   #0, r1
  FFF780FF  3F6904            rtsd    #10h, r6-r9
loc_FFF78102:
  ; XREF IN: 0xFFF780F2(Code_Near_Jump)
  FFF78102  3F6904            rtsd    #10h, r6-r9
