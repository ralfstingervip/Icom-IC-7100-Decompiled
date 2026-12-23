; ============================================================================
; Function: sub_FFF1CC1A
; Address:  0xFFF1CC1A - 0xFFF1CC36 (size=28 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2493D (sub_FFF24930) [Code_Near_Call]
;   <- 0xFFF28734 (sub_FFF2872F) [Code_Near_Call]
; ============================================================================

sub_FFF1CC1A:
  ; XREF IN: 0xFFF2493D(Code_Near_Call), 0xFFF28734(Code_Near_Call)
  FFF1CC1A  FB3267B4F9FF      mov.l   #unk_FFF9B467, r3  ; XREF OUT: 0xFFF9B467:unk_FFF9B467
  FFF1CC20  754411            mov.l   #11h, r4
loc_FFF1CC23:
  ; XREF IN: 0xFFF1CC33(Code_Near_Jump)
  FFF1CC23  FD3835            movu.b  [r3+], r5
  FFF1CC26  6014              sub     #1, r4
  FFF1CC28  FD74D555          xor     #55h, r5 ; 'U'
  FFF1CC2C  5B44              movu.b  r4, r4
  FFF1CC2E  FD2015            mov.b   r5, [r1+]
  FFF1CC31  6104              cmp     #0, r4
  FFF1CC33  21F0              bne.b   loc_FFF1CC23  ; XREF OUT: 0xFFF1CC23:loc_FFF1CC23
  FFF1CC35  02                rts
