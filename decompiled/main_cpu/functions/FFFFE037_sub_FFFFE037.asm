; ============================================================================
; Function: sub_FFFFE037
; Address:  0xFFFFE037 - 0xFFFFE0D2 (size=155 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B78A (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFFFC5C0 (boot_reset) [Code_Near_Call]
; ============================================================================

sub_FFFFE037:
  ; XREF IN: 0xFFF1B78A(Code_Near_Call), 0xFFFFC5C0(Code_Near_Call)
  FFFFE037  FB4E06C008        mov.l   #byte_8C006, r4  ; XREF OUT: 0x0008C006:byte_8C006
  FFFFE03C  F14020            bset    #0, 20h[r4].b
  FFFFE03F  FB3E00C008        mov.l   #PORT0_DDR, r3  ; XREF OUT: 0x0008C000:PORT0_DDR
  FFFFE044  6602              mov.l   #0, r2
  FFFFE046  F9342001          mov.b   #1, 20h[r3]
  FFFFE04A  F83401            mov.b   #1, [r3]
  FFFFE04D  F93421B8          mov.b   #-48h, 21h[r3]
  FFFFE051  3C31B8            mov.b   #-48h, 1[r3]
  FFFFE054  F9342240          mov.b   #40h, 22h[r3] ; '@'
  FFFFE058  3C3240            mov.b   #40h, 2[r3] ; '@'
  FFFFE05B  C73282            mov.b   r2, 82h[r3]
  FFFFE05E  C73223            mov.b   r2, 23h[r3]
  FFFFE061  80BA              mov.b   r2, 3[r3]
  FFFFE063  C73224            mov.b   r2, 24h[r3]
  FFFFE066  8132              mov.b   r2, 4[r3]
  FFFFE068  C73225            mov.b   r2, 25h[r3]
  FFFFE06B  3C3590            mov.b   #-70h, 5[r3]
  FFFFE06E  754519            mov.l   #19h, r5
  FFFFE071  F54220            btst    #2, 20h[r4].b
  FFFFE074  14                beq.s   loc_FFFFE078  ; XREF OUT: 0xFFFFE078:loc_FFFFE078
  FFFFE075  75451D            mov.l   #1Dh, r5
loc_FFFFE078:
  ; XREF IN: 0xFFFFE074(Code_Near_Jump)
  FFFFE078  C74520            mov.b   r5, 20h[r4]
  FFFFE07B  F8441D            mov.b   #1Dh, [r4]
  FFFFE07E  F934270D          mov.b   #0Dh, 27h[r3]
  FFFFE082  3C371D            mov.b   #1Dh, 7[r3]
  FFFFE085  C73228            mov.b   r2, 28h[r3]
  FFFFE088  3C381B            mov.b   #1Bh, 8[r3]
  FFFFE08B  F9342902          mov.b   #2, 29h[r3]
  FFFFE08F  3C39CE            mov.b   #-32h, 9[r3]
  FFFFE092  C7322A            mov.b   r2, 2Ah[r3]
  FFFFE095  C732CA            mov.b   r2, 0CAh[r3]
  FFFFE098  C7322B            mov.b   r2, 2Bh[r3]
  FFFFE09B  82BA              mov.b   r2, 0Bh[r3]
  FFFFE09D  C732CB            mov.b   r2, 0CBh[r3]
  FFFFE0A0  F9342C80          mov.b   #-80h, 2Ch[r3]
  FFFFE0A4  3C3CBC            mov.b   #-44h, 0Ch[r3]
  FFFFE0A7  C7328C            mov.b   r2, 8Ch[r3]
  FFFFE0AA  C732CC            mov.b   r2, 0CCh[r3]
  FFFFE0AD  C7322D            mov.b   r2, 2Dh[r3]
  FFFFE0B0  833A              mov.b   r2, 0Dh[r3]
  FFFFE0B2  C732CD            mov.b   r2, 0CDh[r3]
  FFFFE0B5  C7322E            mov.b   r2, 2Eh[r3]
  FFFFE0B8  83B2              mov.b   r2, 0Eh[r3]
  FFFFE0BA  C732CE            mov.b   r2, 0CEh[r3]
  FFFFE0BD  C7322F            mov.b   r2, 2Fh[r3]
  FFFFE0C0  3C3F3F            mov.b   #3Fh, 0Fh[r3] ; '?'
  FFFFE0C3  F9343040          mov.b   #40h, 30h[r3] ; '@'
  FFFFE0C7  3CB07F            mov.b   #7Fh, 10h[r3]
  FFFFE0CA  F9343125          mov.b   #25h, 31h[r3] ; '%'
  FFFFE0CE  3CB12D            mov.b   #2Dh, 11h[r3] ; '-'
  FFFFE0D1  02                rts
