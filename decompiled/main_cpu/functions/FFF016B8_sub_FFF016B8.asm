; ============================================================================
; Function: sub_FFF016B8
; Address:  0xFFF016B8 - 0xFFF016DC (size=36 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF012AE (sub_FFF0124A) [Code_Near_Call]
;   <- 0xFFF01425 (sub_FFF013C1) [Code_Near_Call]
;   <- 0xFFF015EE (sub_FFF01586) [Code_Near_Call]
; ============================================================================

sub_FFF016B8:
  ; XREF IN: 0xFFF012AE(Code_Near_Call), 0xFFF01425(Code_Near_Call), 0xFFF015EE(Code_Near_Call)
  FFF016B8  EF35              mov.l   r3, r5
  FFF016BA  EF43              mov.l   r4, r3
  FFF016BC  5B54              movu.b  r5, r4
  FFF016BE  7554FF            cmp     #-1, r4
  FFF016C1  1C                bne.s   loc_FFF016C5  ; XREF OUT: 0xFFF016C5:loc_FFF016C5
  FFF016C2  8112              mov.b   r2, 4[r1]
  FFF016C4  0F                bra.s   loc_FFF016CB  ; XREF OUT: 0xFFF016CB:loc_FFF016CB
loc_FFF016C5:
  ; XREF IN: 0xFFF016C1(Code_Near_Jump)
  FFF016C5  EC15              mov.l   [r1], r5
  FFF016C7  4B45              add     r4, r5
  FFF016C9  C352              mov.b   r2, [r5]
loc_FFF016CB:
  ; XREF IN: 0xFFF016C4(Code_Near_Jump)
  FFF016CB  EC14              mov.l   [r1], r4
  FFF016CD  5B22              movu.b  r2, r2
  FFF016CF  4B24              add     r2, r4
  FFF016D1  C343              mov.b   r3, [r4]
  FFF016D3  5B33              movu.b  r3, r3
  FFF016D5  7553FF            cmp     #-1, r3
  FFF016D8  1B                bne.s   loc_FFF016DB  ; XREF OUT: 0xFFF016DB:loc_FFF016DB
  FFF016D9  811A              mov.b   r2, 5[r1]
loc_FFF016DB:
  ; XREF IN: 0xFFF016D8(Code_Near_Jump)
  FFF016DB  02                rts
