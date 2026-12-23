; ============================================================================
; Function: sub_FFF56FD5
; Address:  0xFFF56FD5 - 0xFFF57053 (size=126 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1C8CF (sub_FFF1C774) [Code_Near_Call]
;   <- 0xFFF3EFBC (sub_FFF3EF7E) [Code_Near_Jump]
;   <- 0xFFF4CB1D (sub_FFF4CB1B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4C9C2 (sub_FFF4C9C2) [Code_Near_Call]
;   -> 0xFFF5906F (sub_FFF5906F) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD45: 'CQCQCQ  '
; ============================================================================

sub_FFF56FD5:
  ; XREF IN: 0xFFF1C8CF(Code_Near_Call), 0xFFF3EFBC(Code_Near_Jump), 0xFFF4CB1D(Code_Near_Call)
  FFF56FD5  6E67              pushm   r6-r7
  FFF56FD7  FB72B40F0000      mov.l   #byte_FB4, r7  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF56FDD  EF16              mov.l   r1, r6
  FFF56FDF  A8F9              mov.l   0Ch[r7], r1
  FFF56FE1  5B66              movu.b  r6, r6
  FFF56FE3  05DF59FF          bsr.a   sub_FFF4C9C2  ; XREF OUT: 0xFFF4C9C2:sub_FFF4C9C2
  FFF56FE7  A8FB              mov.l   0Ch[r7], r3
  FFF56FE9  6604              mov.l   #0, r4
  FFF56FEB  80BC              mov.b   r4, 3[r3]
  FFF56FED  A8FB              mov.l   0Ch[r7], r3
  FFF56FEF  8134              mov.b   r4, 4[r3]
  FFF56FF1  A8FD              mov.l   0Ch[r7], r5
  FFF56FF3  FB3EFFFF00        mov.l   #byte_FFFF, r3  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF56FF8  6255              add     #5, r5
  FFF56FFA  D353              mov.w   r3, [r5]
  FFF56FFC  A8FA              mov.l   0Ch[r7], r2
  FFF56FFE  C72446            mov.b   r4, 46h[r2]
  FFF57001  A8FA              mov.l   0Ch[r7], r2
  FFF57003  F92447FF          mov.b   #-1, 47h[r2]
  FFF57007  A8FA              mov.l   0Ch[r7], r2
  FFF57009  F92448FF          mov.b   #-1, 48h[r2]
  FFF5700D  A8FA              mov.l   0Ch[r7], r2
  FFF5700F  712549            add     #49h, r2, r5 ; 'I'
  FFF57012  D353              mov.w   r3, [r5]
  FFF57014  6106              cmp     #0, r6
  FFF57016  201A              beq.b   loc_FFF57030  ; XREF OUT: 0xFFF57030:loc_FFF57030
  FFF57018  A8FD              mov.l   0Ch[r7], r5
  FFF5701A  6683              mov.l   #8, r3
  FFF5701C  71514B            add     #4Bh, r5, r1 ; 'K'
  FFF5701F  754220            mov.l   #20h, r2 ; ' '
  FFF57022  7F88              sstr.b
  FFF57024  6683              mov.l   #8, r3
  FFF57026  A8FD              mov.l   0Ch[r7], r5
  FFF57028  754220            mov.l   #20h, r2 ; ' '
  FFF5702B  715153            add     #53h, r5, r1 ; 'S'
  FFF5702E  7F88              sstr.b
loc_FFF57030:
  ; XREF IN: 0xFFF57016(Code_Near_Jump)
  FFF57030  A8F9              mov.l   0Ch[r7], r1
  FFF57032  6271              add     #7, r1
  FFF57034  053B2000          bsr.a   sub_FFF5906F  ; XREF OUT: 0xFFF5906F:sub_FFF5906F
  FFF57038  A8FD              mov.l   0Ch[r7], r5
  FFF5703A  71515B            add     #5Bh, r5, r1 ; '['
  FFF5703D  05322000          bsr.a   sub_FFF5906F  ; XREF OUT: 0xFFF5906F:sub_FFF5906F
  FFF57041  A8FD              mov.l   0Ch[r7], r5
  FFF57043  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF57049  71517D            add     #7Dh, r5, r1 ; '}'
  FFF5704C  6683              mov.l   #8, r3
  FFF5704E  7F8F              smovf
  FFF57050  3F6702            rtsd    #8, r6-r7
