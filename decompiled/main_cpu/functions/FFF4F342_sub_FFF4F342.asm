; ============================================================================
; Function: sub_FFF4F342
; Address:  0xFFF4F342 - 0xFFF4F369 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4F3B1 (sub_FFF4F3A3) [Code_Near_Jump]
; ============================================================================

sub_FFF4F342:
  ; XREF IN: 0xFFF4F3B1(Code_Near_Jump)
  FFF4F342  EF1F              mov.l   r1, r15
  FFF4F344  5914C8            movu.b  0C8h[r1], r4
  FFF4F347  6601              mov.l   #0, r1
  FFF4F349  5B33              movu.b  r3, r3
  FFF4F34B  2E16              bra.b   loc_FFF4F361  ; XREF OUT: 0xFFF4F361:loc_FFF4F361
loc_FFF4F34D:
  ; XREF IN: 0xFFF4F363(Code_Near_Jump)
  FFF4F34D  5825              movu.b  [r2], r5
  FFF4F34F  FE04F5            mov.b   r5, [r4, r15]
  FFF4F352  6214              add     #1, r4
  FFF4F354  5B44              movu.b  r4, r4
  FFF4F356  7554C7            cmp     #-39h, r4
  FFF4F359  2504              bleu.b  loc_FFF4F35D  ; XREF OUT: 0xFFF4F35D:loc_FFF4F35D
  FFF4F35B  6604              mov.l   #0, r4
loc_FFF4F35D:
  ; XREF IN: 0xFFF4F359(Code_Near_Jump)
  FFF4F35D  6211              add     #1, r1
  FFF4F35F  6212              add     #1, r2
loc_FFF4F361:
  ; XREF IN: 0xFFF4F34B(Code_Near_Jump)
  FFF4F361  4731              cmp     r3, r1
  FFF4F363  29EA              blt.b   loc_FFF4F34D  ; XREF OUT: 0xFFF4F34D:loc_FFF4F34D
  FFF4F365  C7F4C8            mov.b   r4, 0C8h[r15]
  FFF4F368  02                rts
