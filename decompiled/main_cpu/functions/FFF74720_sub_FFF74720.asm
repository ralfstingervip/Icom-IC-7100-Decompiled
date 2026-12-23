; ============================================================================
; Function: sub_FFF74720
; Address:  0xFFF74720 - 0xFFF7476F (size=79 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7477B (sub_FFF7476F) [Code_Near_Call]
; ============================================================================

sub_FFF74720:
  ; XREF IN: 0xFFF7477B(Code_Near_Call)
  FFF74720  7EA6              push.l  r6
  FFF74722  EF26              mov.l   r2, r6
  FFF74724  6602              mov.l   #0, r2
  FFF74726  EF65              mov.l   r6, r5
  FFF74728  0F                bra.s   loc_FFF7472F  ; XREF OUT: 0xFFF7472F:loc_FFF7472F
loc_FFF74729:
  ; XREF IN: 0xFFF74731(Code_Near_Jump)
  FFF74729  FD74850A          div     #0Ah, r5
  FFF7472D  6212              add     #1, r2
loc_FFF7472F:
  ; XREF IN: 0xFFF74728(Code_Near_Jump)
  FFF7472F  6105              cmp     #0, r5
  FFF74731  21F8              bne.b   loc_FFF74729  ; XREF OUT: 0xFFF74729:loc_FFF74729
  FFF74733  F8147E            mov.b   #7Eh, [r1] ; '~'
  FFF74736  6211              add     #1, r1
  FFF74738  661F              mov.l   #1, r15
  FFF7473A  2E2A              bra.b   loc_FFF74764  ; XREF OUT: 0xFFF74764:loc_FFF74764
loc_FFF7473C:
  ; XREF IN: 0xFFF74768(Code_Near_Jump)
  FFF7473C  7125FF            add     #-1, r2, r5
  FFF7473F  5B55              movu.b  r5, r5
  FFF74741  EF63              mov.l   r6, r3
  FFF74743  6604              mov.l   #0, r4
  FFF74745  0F                bra.s   loc_FFF7474C  ; XREF OUT: 0xFFF7474C:loc_FFF7474C
loc_FFF74746:
  ; XREF IN: 0xFFF7474E(Code_Near_Jump)
  FFF74746  FD74830A          div     #0Ah, r3
  FFF7474A  6214              add     #1, r4
loc_FFF7474C:
  ; XREF IN: 0xFFF74745(Code_Near_Jump)
  FFF7474C  4754              cmp     r5, r4
  FFF7474E  29F8              blt.b   loc_FFF74746  ; XREF OUT: 0xFFF74746:loc_FFF74746
  FFF74750  EF35              mov.l   r3, r5
  FFF74752  FD74850A          div     #0Ah, r5
  FFF74756  63A5              mul     #0Ah, r5
  FFF74758  4353              sub     r5, r3
  FFF7475A  713430            add     #30h, r3, r4 ; '0'
  FFF7475D  FD2014            mov.b   r4, [r1+]
  FFF74760  6012              sub     #1, r2
  FFF74762  621F              add     #1, r15
loc_FFF74764:
  ; XREF IN: 0xFFF7473A(Code_Near_Jump)
  FFF74764  5B22              movu.b  r2, r2
  FFF74766  6102              cmp     #0, r2
  FFF74768  21D4              bne.b   loc_FFF7473C  ; XREF OUT: 0xFFF7473C:loc_FFF7473C
  FFF7476A  EFF1              mov.l   r15, r1
  FFF7476C  3F6601            rtsd    #4, r6-r6
