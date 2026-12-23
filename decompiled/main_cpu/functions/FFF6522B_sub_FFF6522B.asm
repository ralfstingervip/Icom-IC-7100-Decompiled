; ============================================================================
; Function: sub_FFF6522B
; Address:  0xFFF6522B - 0xFFF652BD (size=146 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF5E3A3 (sub_FFF5E2CC) [Code_Near_Call]
;   <- 0xFFF62E78 (sub_FFF62DB2) [Code_Near_Call]
;   <- 0xFFF6D54E (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6E8BD (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6F9B4 (sub_FFF6F81B) [Code_Near_Call]
; ============================================================================

sub_FFF6522B:
  ; XREF IN: 0xFFF5E3A3(Code_Near_Call), 0xFFF62E78(Code_Near_Call), 0xFFF6D54E(Code_Near_Call), 0xFFF6E8BD(Code_Near_Call), 0xFFF6F9B4(Code_Near_Call)
  FFF6522B  6E68              pushm   r6-r8
  FFF6522D  5B22              movu.b  r2, r2
  FFF6522F  EF1F              mov.l   r1, r15
  FFF65231  6102              cmp     #0, r2
  FFF65233  15                beq.s   loc_FFF65238  ; XREF OUT: 0xFFF65238:loc_FFF65238
  FFF65234  59F539            movu.b  39h[r15], r5
  FFF65237  0C                bra.s   loc_FFF6523B  ; XREF OUT: 0xFFF6523B:loc_FFF6523B
loc_FFF65238:
  ; XREF IN: 0xFFF65233(Code_Near_Jump)
  FFF65238  59F538            movu.b  38h[r15], r5
loc_FFF6523B:
  ; XREF IN: 0xFFF65237(Code_Near_Jump)
  FFF6523B  EF58              mov.l   r5, r8
  FFF6523D  59F521            movu.b  21h[r15], r5
  FFF65240  59F320            movu.b  20h[r15], r3
  FFF65243  4753              cmp     r5, r3
  FFF65245  210D              bne.b   loc_FFF65252  ; XREF OUT: 0xFFF65252:loc_FFF65252
  FFF65247  EDF509            mov.l   24h[r15], r5
  FFF6524A  4B85              add     r8, r5
  FFF6524C  E7F509            mov.l   r5, 24h[r15]
  FFF6524F  3F6803            rtsd    #0Ch, r6-r8
loc_FFF65252:
  ; XREF IN: 0xFFF65245(Code_Near_Jump)
  FFF65252  71F604            add     #4, r15, r6
  FFF65255  EF67              mov.l   r6, r7
  FFF65257  EF52              mov.l   r5, r2
loc_FFF65259:
  ; XREF IN: 0xFFF65289(Code_Near_Jump)
  FFF65259  5B22              movu.b  r2, r2
  FFF6525B  FDC321            shll    #3, r2, r1
  FFF6525E  FF2571            add     r7, r1, r5
  FFF65261  068458            cmp     [r5].l, r8
  FFF65264  2413              bgtu.b  loc_FFF65277  ; XREF OUT: 0xFFF65277:loc_FFF65277
  FFF65266  FF24F1            add     r15, r1, r4
  FFF65269  A84D              mov.l   4[r4], r5
  FFF6526B  4385              sub     r8, r5
  FFF6526D  A04D              mov.l   r5, 4[r4]
  FFF6526F  EC45              mov.l   [r4], r5
  FFF65271  4B85              add     r8, r5
  FFF65273  E345              mov.l   r5, [r4]
  FFF65275  2E1E              bra.b   loc_FFF65293  ; XREF OUT: 0xFFF65293:loc_FFF65293
loc_FFF65277:
  ; XREF IN: 0xFFF65264(Code_Near_Jump)
  FFF65277  6212              add     #1, r2
  FFF65279  5B24              movu.b  r2, r4
  FFF6527B  EF45              mov.l   r4, r5
  FFF6527D  FD748504          div     #4, r5
  FFF65281  6345              mul     #4, r5
  FFF65283  4354              sub     r5, r4
  FFF65285  5B42              movu.b  r4, r2
  FFF65287  4723              cmp     r2, r3
  FFF65289  21D0              bne.b   loc_FFF65259  ; XREF OUT: 0xFFF65259:loc_FFF65259
  FFF6528B  EDF509            mov.l   24h[r15], r5
  FFF6528E  4B85              add     r8, r5
  FFF65290  E7F509            mov.l   r5, 24h[r15]
loc_FFF65293:
  ; XREF IN: 0xFFF65275(Code_Near_Jump)
  FFF65293  59F321            movu.b  21h[r15], r3
  FFF65296  FDC335            shll    #3, r3, r5
  FFF65299  4B56              add     r5, r6
  FFF6529B  EC65              mov.l   [r6], r5
  FFF6529D  45F538            cmp     38h[r15], r5
  FFF652A0  221A              bgeu.b  loc_FFF652BA  ; XREF OUT: 0xFFF652BA:loc_FFF652BA
loc_FFF652A2:
  ; XREF IN: 0xFFF652B8(Code_Near_Jump)
  FFF652A2  6213              add     #1, r3
  FFF652A4  6433              and     #3, r3
  FFF652A6  C7F321            mov.b   r3, 21h[r15]
  FFF652A9  45F320            cmp     20h[r15], r3
  FFF652AC  200E              beq.b   loc_FFF652BA  ; XREF OUT: 0xFFF652BA:loc_FFF652BA
  FFF652AE  FDC334            shll    #3, r3, r4
  FFF652B1  4B74              add     r7, r4
  FFF652B3  EC44              mov.l   [r4], r4
  FFF652B5  45F438            cmp     38h[r15], r4
  FFF652B8  23EA              bltu.b  loc_FFF652A2  ; XREF OUT: 0xFFF652A2:loc_FFF652A2
loc_FFF652BA:
  ; XREF IN: 0xFFF652A0(Code_Near_Jump), 0xFFF652AC(Code_Near_Jump)
  FFF652BA  3F6803            rtsd    #0Ch, r6-r8
