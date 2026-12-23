; ============================================================================
; Function: sub_FFF1C961
; Address:  0xFFF1C961 - 0xFFF1C9EF (size=142 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B626 (sub_FFF1B612) [Code_Near_Call]
;   <- 0xFFF1D0B2 (sub_FFF1CF3E) [Code_Near_Call]
; ============================================================================

sub_FFF1C961:
  ; XREF IN: 0xFFF1B626(Code_Near_Call), 0xFFF1D0B2(Code_Near_Call)
  FFF1C961  FB3E00C008        mov.l   #PORT0_DDR, r3  ; XREF OUT: 0x0008C000:PORT0_DDR
  FFF1C966  6602              mov.l   #0, r2
  FFF1C968  FB4E01C008        mov.l   #byte_8C001, r4  ; XREF OUT: 0x0008C001:byte_8C001
  FFF1C96D  5B11              movu.b  r1, r1
  FFF1C96F  C73220            mov.b   r2, 20h[r3]
  FFF1C972  C332              mov.b   r2, [r3]
  FFF1C974  C74220            mov.b   r2, 20h[r4]
  FFF1C977  C342              mov.b   r2, [r4]
  FFF1C979  C73222            mov.b   r2, 22h[r3]
  FFF1C97C  80B2              mov.b   r2, 2[r3]
  FFF1C97E  C73282            mov.b   r2, 82h[r3]
  FFF1C981  C73223            mov.b   r2, 23h[r3]
  FFF1C984  80BA              mov.b   r2, 3[r3]
  FFF1C986  C73224            mov.b   r2, 24h[r3]
  FFF1C989  8132              mov.b   r2, 4[r3]
  FFF1C98B  C73225            mov.b   r2, 25h[r3]
  FFF1C98E  813A              mov.b   r2, 5[r3]
  FFF1C990  EF25              mov.l   r2, r5
  FFF1C992  6101              cmp     #0, r1
  FFF1C994  1F                bne.s   loc_FFF1C99B  ; XREF OUT: 0xFFF1C99B:loc_FFF1C99B
  FFF1C995  F54140            btst    #1, 40h[r4].b
  FFF1C998  13                beq.s   loc_FFF1C99B  ; XREF OUT: 0xFFF1C99B:loc_FFF1C99B
  FFF1C999  6645              mov.l   #4, r5
loc_FFF1C99B:
  ; XREF IN: 0xFFF1C994(Code_Near_Jump), 0xFFF1C998(Code_Near_Jump)
  FFF1C99B  C73526            mov.b   r5, 26h[r3]
  FFF1C99E  3C3605            mov.b   #5, 6[r3]
  FFF1C9A1  C73227            mov.b   r2, 27h[r3]
  FFF1C9A4  81BA              mov.b   r2, 7[r3]
  FFF1C9A6  C73228            mov.b   r2, 28h[r3]
  FFF1C9A9  8232              mov.b   r2, 8[r3]
  FFF1C9AB  C73229            mov.b   r2, 29h[r3]
  FFF1C9AE  3C390C            mov.b   #0Ch, 9[r3]
  FFF1C9B1  C7322A            mov.b   r2, 2Ah[r3]
  FFF1C9B4  C732CA            mov.b   r2, 0CAh[r3]
  FFF1C9B7  C7322B            mov.b   r2, 2Bh[r3]
  FFF1C9BA  82BA              mov.b   r2, 0Bh[r3]
  FFF1C9BC  C732CB            mov.b   r2, 0CBh[r3]
  FFF1C9BF  C7322C            mov.b   r2, 2Ch[r3]
  FFF1C9C2  8332              mov.b   r2, 0Ch[r3]
  FFF1C9C4  C7328C            mov.b   r2, 8Ch[r3]
  FFF1C9C7  C732CC            mov.b   r2, 0CCh[r3]
  FFF1C9CA  C7322D            mov.b   r2, 2Dh[r3]
  FFF1C9CD  833A              mov.b   r2, 0Dh[r3]
  FFF1C9CF  C732CD            mov.b   r2, 0CDh[r3]
  FFF1C9D2  C7322E            mov.b   r2, 2Eh[r3]
  FFF1C9D5  83B2              mov.b   r2, 0Eh[r3]
  FFF1C9D7  C732CE            mov.b   r2, 0CEh[r3]
  FFF1C9DA  C7322F            mov.b   r2, 2Fh[r3]
  FFF1C9DD  3C3F3F            mov.b   #3Fh, 0Fh[r3] ; '?'
  FFF1C9E0  F9343040          mov.b   #40h, 30h[r3] ; '@'
  FFF1C9E4  3CB07F            mov.b   #7Fh, 10h[r3]
  FFF1C9E7  F9343125          mov.b   #25h, 31h[r3] ; '%'
  FFF1C9EB  3CB1AD            mov.b   #-53h, 11h[r3]
  FFF1C9EE  02                rts
