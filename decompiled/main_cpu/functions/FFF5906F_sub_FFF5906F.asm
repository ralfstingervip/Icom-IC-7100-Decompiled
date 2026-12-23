; ============================================================================
; Function: sub_FFF5906F
; Address:  0xFFF5906F - 0xFFF590E4 (size=117 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF511D2 (sub_FFF511AB) [Code_Near_Call]
;   <- 0xFFF51237 (sub_FFF51217) [Code_Near_Call]
;   <- 0xFFF5129A (sub_FFF51217) [Code_Near_Call]
;   <- 0xFFF57034 (sub_FFF56FD5) [Code_Near_Call]
;   <- 0xFFF5703D (sub_FFF56FD5) [Code_Near_Call]
;   <- 0xFFF59107 (sub_FFF590E4) [Code_Near_Jump]
; ============================================================================

sub_FFF5906F:
  ; XREF IN: 0xFFF511D2(Code_Near_Call), 0xFFF51237(Code_Near_Call), 0xFFF5129A(Code_Near_Call), 0xFFF57034(Code_Near_Call), 0xFFF5703D(Code_Near_Call), 0xFFF59107(Code_Near_Jump)
  FFF5906F  7EA6              push.l  r6
  FFF59071  EF16              mov.l   r1, r6
  FFF59073  62A1              add     #0Ah, r1
  FFF59075  754310            mov.l   #10h, r3
  FFF59078  754220            mov.l   #20h, r2 ; ' '
  FFF5907B  7F88              sstr.b
  FFF5907D  71611A            add     #1Ah, r6, r1
  FFF59080  6683              mov.l   #8, r3
  FFF59082  754220            mov.l   #20h, r2 ; ' '
  FFF59085  7F88              sstr.b
  FFF59087  716122            add     #22h, r6, r1 ; '"'
  FFF5908A  6683              mov.l   #8, r3
  FFF5908C  754220            mov.l   #20h, r2 ; ' '
  FFF5908F  7F88              sstr.b
  FFF59091  71612A            add     #2Ah, r6, r1 ; '*'
  FFF59094  6683              mov.l   #8, r3
  FFF59096  754220            mov.l   #20h, r2 ; ' '
  FFF59099  7F88              sstr.b
  FFF5909B  6605              mov.l   #0, r5
  FFF5909D  C7653C            mov.b   r5, 3Ch[r6]
  FFF590A0  826D              mov.b   r5, 9[r6]
  FFF590A2  E365              mov.l   r5, [r6]
  FFF590A4  A06D              mov.l   r5, 4[r6]
  FFF590A6  B265              movu.b  8[r6], r5
  FFF590A8  716132            add     #32h, r6, r1 ; '2'
  FFF590AB  75253F            and     #3Fh, r5 ; '?'
  FFF590AE  8265              mov.b   r5, 8[r6]
  FFF590B0  F16D08            bclr    #5, 8[r6].b
  FFF590B3  F16C08            bclr    #4, 8[r6].b
  FFF590B6  B265              movu.b  8[r6], r5
  FFF590B8  6633              mov.l   #3, r3
  FFF590BA  7625F300          and     #0F3h, r5
  FFF590BE  8265              mov.b   r5, 8[r6]
  FFF590C0  6602              mov.l   #0, r2
  FFF590C2  7F88              sstr.b
  FFF590C4  F964354E          mov.b   #4Eh, 35h[r6] ; 'N'
  FFF590C8  716136            add     #36h, r6, r1 ; '6'
  FFF590CB  6633              mov.l   #3, r3
  FFF590CD  6602              mov.l   #0, r2
  FFF590CF  7F88              sstr.b
  FFF590D1  71653D            add     #3Dh, r6, r5 ; '='
  FFF590D4  F9643945          mov.b   #45h, 39h[r6] ; 'E'
  FFF590D8  F9691DFF7F        mov.w   #7FFFh, 3Ah[r6]
  FFF590DD  F859FFFF          mov.w   #-1, [r5]
  FFF590E1  3F6601            rtsd    #4, r6-r6
