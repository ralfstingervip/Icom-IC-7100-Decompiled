; ============================================================================
; Function: sub_FFF2428F
; Address:  0xFFF2428F - 0xFFF242D0 (size=65 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0FDBC (sub_FFF0FDA2) [Code_Near_Call]
;   <- 0xFFF242D4 (sub_FFF242D0) [Code_Near_Call]
;   <- 0xFFF242F4 (sub_FFF242F0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF2428F:
  ; XREF IN: 0xFFF0FDBC(Code_Near_Call), 0xFFF242D4(Code_Near_Call), 0xFFF242F4(Code_Near_Call)
  FFF2428F  6E67              pushm   r6-r7
  FFF24291  FB527BAF0000      mov.l   #byte_AF7B, r5  ; XREF OUT: 0x0000AF7B:byte_AF7B
  FFF24297  5853              movu.b  [r5], r3
  FFF24299  EF14              mov.l   r1, r4
  FFF2429B  6607              mov.l   #0, r7
  FFF2429D  6103              cmp     #0, r3
  FFF2429F  202C              beq.b   loc_FFF242CB  ; XREF OUT: 0xFFF242CB:loc_FFF242CB
  FFF242A1  FBF27AAF0000      mov.l   #byte_AF7A, r15  ; XREF OUT: 0x0000AF7A:byte_AF7A
  FFF242A7  58F1              movu.b  [r15], r1
  FFF242A9  5B44              movu.b  r4, r4
  FFF242AB  6602              mov.l   #0, r2
  FFF242AD  EF16              mov.l   r1, r6
  FFF242AF  05BA6AFF          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF242B3  4761              cmp     r6, r1
  FFF242B5  2016              beq.b   loc_FFF242CB  ; XREF OUT: 0xFFF242CB:loc_FFF242CB
  FFF242B7  FBF27AAF0000      mov.l   #byte_AF7A, r15  ; XREF OUT: 0x0000AF7A:byte_AF7A
  FFF242BD  C3F1              mov.b   r1, [r15]
  FFF242BF  6621              mov.l   #2, r1
  FFF242C1  05984400          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF242C5  05439B02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF242C9  6617              mov.l   #1, r7
loc_FFF242CB:
  ; XREF IN: 0xFFF2429F(Code_Near_Jump), 0xFFF242B5(Code_Near_Jump)
  FFF242CB  EF71              mov.l   r7, r1
  FFF242CD  3F6702            rtsd    #8, r6-r7
