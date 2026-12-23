; ============================================================================
; Function: sub_FFF3D96E
; Address:  0xFFF3D96E - 0xFFF3D9C6 (size=88 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B886 (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3DA0B (sub_FFF3DA0B) [Code_Near_Call]
; ============================================================================

sub_FFF3D96E:
  ; XREF IN: 0xFFF1B886(Code_Near_Call)
  FFF3D96E  399D00            bsr.w   sub_FFF3DA0B  ; XREF OUT: 0xFFF3DA0B:sub_FFF3DA0B
  FFF3D971  6605              mov.l   #0, r5
  FFF3D973  FB42DE360000      mov.l   #byte_36DE, r4  ; XREF OUT: 0x000036DE:byte_36DE
  FFF3D979  82C5              mov.b   r5, 0Ah[r4]
  FFF3D97B  C345              mov.b   r5, [r4]
  FFF3D97D  81C5              mov.b   r5, 6[r4]
  FFF3D97F  8245              mov.b   r5, 8[r4]
  FFF3D981  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF3D987  F456              btst    #6, [r5].b
  FFF3D989  FCDB52            scgeu.l r5
  FFF3D98C  FB422FD90000      mov.l   #byte_D92F, r4  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D992  C345              mov.b   r5, [r4]
  FFF3D994  6605              mov.l   #0, r5
  FFF3D996  804D              mov.b   r5, 1[r4]
  FFF3D998  904D              mov.w   r5, 2[r4]
  FFF3D99A  8145              mov.b   r5, 4[r4]
  FFF3D99C  FB1234D90000      mov.l   #byte_D934, r1  ; XREF OUT: 0x0000D934:byte_D934
  FFF3D9A2  6683              mov.l   #8, r3
  FFF3D9A4  754220            mov.l   #20h, r2 ; ' '
  FFF3D9A7  7F88              sstr.b
  FFF3D9A9  6605              mov.l   #0, r5
  FFF3D9AB  FB422FD90000      mov.l   #byte_D92F, r4  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D9B1  834D              mov.b   r5, 0Dh[r4]
  FFF3D9B3  83C5              mov.b   r5, 0Eh[r4]
  FFF3D9B5  FB423ED90000      mov.l   #byte_D93E, r4  ; XREF OUT: 0x0000D93E:byte_D93E
  FFF3D9BB  C345              mov.b   r5, [r4]
  FFF3D9BD  FB423FD90000      mov.l   #byte_D93F, r4  ; XREF OUT: 0x0000D93F:byte_D93F
  FFF3D9C3  C345              mov.b   r5, [r4]
  FFF3D9C5  02                rts
