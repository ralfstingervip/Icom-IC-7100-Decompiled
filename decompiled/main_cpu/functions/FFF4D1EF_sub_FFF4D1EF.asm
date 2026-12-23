; ============================================================================
; Function: sub_FFF4D1EF
; Address:  0xFFF4D1EF - 0xFFF4D220 (size=49 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF37FDE (sub_FFF37FDC) [Code_Near_Jump]
;   <- 0xFFF518E0 (sub_FFF518BD) [Code_Near_Call]
;   <- 0xFFF51B62 (sub_FFF51B28) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5741D (sub_FFF5741D) [Code_Near_Call]
;   -> 0xFFF4D22C (sub_FFF4D22C) [Code_Near_Call]
; ============================================================================

sub_FFF4D1EF:
  ; XREF IN: 0xFFF37FDE(Code_Near_Jump), 0xFFF518E0(Code_Near_Call), 0xFFF51B62(Code_Near_Call)
  FFF4D1EF  6E68              pushm   r6-r8
  FFF4D1F1  EF17              mov.l   r1, r7
  FFF4D1F3  052AA200          bsr.a   sub_FFF5741D  ; XREF OUT: 0xFFF5741D:sub_FFF5741D
  FFF4D1F7  EF16              mov.l   r1, r6
  FFF4D1F9  EF18              mov.l   r1, r8
loc_FFF4D1FB:
  ; XREF IN: 0xFFF4D219(Code_Near_Jump)
  FFF4D1FB  5B77              movu.b  r7, r7
  FFF4D1FD  6107              cmp     #0, r7
  FFF4D1FF  201C              beq.b   loc_FFF4D21B  ; XREF OUT: 0xFFF4D21B:loc_FFF4D21B
  FFF4D201  EF61              mov.l   r6, r1
  FFF4D203  392900            bsr.w   sub_FFF4D22C  ; XREF OUT: 0xFFF4D22C:sub_FFF4D22C
  FFF4D206  7701FFFF00        cmp     #0FFFFh, r1
  FFF4D20B  2110              bne.b   loc_FFF4D21B  ; XREF OUT: 0xFFF4D21B:loc_FFF4D21B
  FFF4D20D  6216              add     #1, r6
  FFF4D20F  5B66              movu.b  r6, r6
  FFF4D211  755619            cmp     #19h, r6
  FFF4D214  1B                bne.s   loc_FFF4D217  ; XREF OUT: 0xFFF4D217:loc_FFF4D217
  FFF4D215  6606              mov.l   #0, r6
loc_FFF4D217:
  ; XREF IN: 0xFFF4D214(Code_Near_Jump)
  FFF4D217  4786              cmp     r8, r6
  FFF4D219  21E2              bne.b   loc_FFF4D1FB  ; XREF OUT: 0xFFF4D1FB:loc_FFF4D1FB
loc_FFF4D21B:
  ; XREF IN: 0xFFF4D1FF(Code_Near_Jump), 0xFFF4D20B(Code_Near_Jump)
  FFF4D21B  EF61              mov.l   r6, r1
  FFF4D21D  3F6803            rtsd    #0Ch, r6-r8
