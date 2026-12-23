; ============================================================================
; Function: sub_FFF773E7
; Address:  0xFFF773E7 - 0xFFF7741B (size=52 bytes, chunks=1)
; Callers (24):
;   <- 0xFFF72584 (sub_FFF7254A) [Code_Near_Call]
;   <- 0xFFF725F1 (sub_FFF725A8) [Code_Near_Call]
;   <- 0xFFF744B9 (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF7501A (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF75095 (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF7509B (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF750A1 (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF75444 (sub_FFF7537F) [Code_Near_Call]
;   <- 0xFFF7544A (sub_FFF7537F) [Code_Near_Call]
;   <- 0xFFF754BD (sub_FFF754AE) [Code_Near_Call]
;   <- 0xFFF75535 (sub_FFF754AE) [Code_Near_Call]
;   <- 0xFFF757EE (sub_FFF7572D) [Code_Near_Call]
;   <- 0xFFF77490 (sub_FFF77479) [Code_Near_Call]
;   <- 0xFFF7753D (sub_FFF774B3) [Code_Near_Call]
;   <- 0xFFF77658 (sub_FFF77630) [Code_Near_Call]
;   <- 0xFFF776B2 (sub_FFF77686) [Code_Near_Call]
;   <- 0xFFF777CE (sub_FFF77733) [Code_Near_Call]
;   <- 0xFFF78187 (sub_FFF78142) [Code_Near_Call]
;   <- 0xFFF78250 (sub_FFF781EA) [Code_Near_Call]
;   <- 0xFFF78836 (sub_FFF78801) [Code_Near_Call]
;   <- 0xFFF78D73 (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78E1D (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF792BB (sub_FFF61296) [Code_Near_Call]
;   <- 0xFFF793C4 (sub_FFF79322) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76EA5 (sub_FFF76EA5) [Code_Near_Call]
; ============================================================================

sub_FFF773E7:
  ; XREF IN: 0xFFF72584(Code_Near_Call), 0xFFF725F1(Code_Near_Call), 0xFFF744B9(Code_Near_Call), 0xFFF7501A(Code_Near_Call), 0xFFF75095(Code_Near_Call), 0xFFF7509B(Code_Near_Call), 0xFFF750A1(Code_Near_Call), 0xFFF75444(Code_Near_Call), ... (+16)
  FFF773E7  6E67              pushm   r6-r7
  FFF773E9  EF16              mov.l   r1, r6
  FFF773EB  AB1F              mov.l   34h[r1], r7
loc_FFF773ED:
  ; XREF IN: 0xFFF77412(Code_Near_Jump)
  FFF773ED  B86D              movu.w  2[r6], r5
  FFF773EF  7C05              btst    #0, r5
  FFF773F1  11                beq.s   loc_FFF773FA  ; XREF OUT: 0xFFF773FA:loc_FFF773FA
  FFF773F2  78F5              bset    #0Fh, r5
  FFF773F4  906D              mov.w   r5, 2[r6]
  FFF773F6  EF61              mov.l   r6, r1
  FFF773F8  2E17              bra.b   loc_FFF7740F  ; XREF OUT: 0xFFF7740F:loc_FFF7740F
loc_FFF773FA:
  ; XREF IN: 0xFFF773F1(Code_Near_Jump)
  FFF773FA  B8F2              movu.w  4[r7], r2
  FFF773FC  7CB2              btst    #0Bh, r2
  FFF773FE  2016              beq.b   loc_FFF77414  ; XREF OUT: 0xFFF77414:loc_FFF77414
  FFF77400  AFFB              mov.l   7Ch[r7], r3
  FFF77402  06856304          cmp     10h[r6].l, r3
  FFF77406  210E              bne.b   loc_FFF77414  ; XREF OUT: 0xFFF77414:loc_FFF77414
  FFF77408  78F2              bset    #0Fh, r2
  FFF7740A  90F2              mov.w   r2, 4[r7]
  FFF7740C  71717C            add     #7Ch, r7, r1 ; '|'
loc_FFF7740F:
  ; XREF IN: 0xFFF773F8(Code_Near_Jump)
  FFF7740F  3996FA            bsr.w   sub_FFF76EA5  ; XREF OUT: 0xFFF76EA5:sub_FFF76EA5
  FFF77412  2EDB              bra.b   loc_FFF773ED  ; XREF OUT: 0xFFF773ED:loc_FFF773ED
loc_FFF77414:
  ; XREF IN: 0xFFF773FE(Code_Near_Jump), 0xFFF77406(Code_Near_Jump)
  FFF77414  7805              bset    #0, r5
  FFF77416  906D              mov.w   r5, 2[r6]
  FFF77418  3F6702            rtsd    #8, r6-r7
