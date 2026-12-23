; ============================================================================
; Function: sub_FFF6B9AB
; Address:  0xFFF6B9AB - 0xFFF6B9D2 (size=39 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF64C3C (sub_FFF64B25) [Code_Near_Call]
;   <- 0xFFF69522 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF695E4 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF698F0 (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF69A9F (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF69BD5 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF6A45C (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A504 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A699 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A736 (sub_FFF6A2BA) [Code_Near_Call]
; ============================================================================

sub_FFF6B9AB:
  ; XREF IN: 0xFFF64C3C(Code_Near_Call), 0xFFF69522(Code_Near_Call), 0xFFF695E4(Code_Near_Call), 0xFFF698F0(Code_Near_Call), 0xFFF69A9F(Code_Near_Call), 0xFFF69BD5(Code_Near_Call), 0xFFF6A45C(Code_Near_Call), 0xFFF6A504(Code_Near_Call), ... (+2)
  FFF6B9AB  7EA6              push.l  r6
  FFF6B9AD  EF16              mov.l   r1, r6
  FFF6B9AF  FB12E1220000      mov.l   #byte_22E1, r1  ; XREF OUT: 0x000022E1:byte_22E1
  FFF6B9B5  754315            mov.l   #15h, r3
  FFF6B9B8  6602              mov.l   #0, r2
  FFF6B9BA  7F88              sstr.b
  FFF6B9BC  5B66              movu.b  r6, r6
  FFF6B9BE  6106              cmp     #0, r6
  FFF6B9C0  210F              bne.b   loc_FFF6B9CF  ; XREF OUT: 0xFFF6B9CF:loc_FFF6B9CF
  FFF6B9C2  FB12CC220000      mov.l   #byte_22CC, r1  ; XREF OUT: 0x000022CC:byte_22CC
  FFF6B9C8  754315            mov.l   #15h, r3
  FFF6B9CB  6602              mov.l   #0, r2
  FFF6B9CD  7F88              sstr.b
loc_FFF6B9CF:
  ; XREF IN: 0xFFF6B9C0(Code_Near_Jump)
  FFF6B9CF  3F6601            rtsd    #4, r6-r6
