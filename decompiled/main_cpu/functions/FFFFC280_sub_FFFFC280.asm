; ============================================================================
; Function: sub_FFFFC280
; Address:  0xFFFFC280 - 0xFFFFC2A1 (size=33 bytes, chunks=1)
; Callers (79):
;   <- 0xFFF05FEA (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF06142 (sub_FFF06096) [Code_Near_Call]
;   <- 0xFFF06238 (sub_FFF061EB) [Code_Near_Call]
;   <- 0xFFF06290 (sub_FFF06241) [Code_Near_Call]
;   <- 0xFFF062A3 (sub_FFF06241) [Code_Near_Call]
;   <- 0xFFF06305 (sub_FFF062B6) [Code_Near_Call]
;   <- 0xFFF0630F (sub_FFF062B6) [Code_Near_Call]
;   <- 0xFFF0632D (sub_FFF062B6) [Code_Near_Call]
;   <- 0xFFF06338 (sub_FFF062B6) [Code_Near_Call]
;   <- 0xFFF0635A (sub_FFF062B6) [Code_Near_Call]
;   <- 0xFFF063BE (sub_FFF063A0) [Code_Near_Call]
;   <- 0xFFF063CE (sub_FFF063A0) [Code_Near_Call]
;   <- 0xFFF0649A (sub_FFF0644B) [Code_Near_Call]
;   <- 0xFFF064A6 (sub_FFF0644B) [Code_Near_Call]
;   <- 0xFFF064BB (sub_FFF0644B) [Code_Near_Call]
;   <- 0xFFF064C7 (sub_FFF0644B) [Code_Near_Call]
;   <- 0xFFF064EA (sub_FFF0644B) [Code_Near_Call]
;   <- 0xFFF06587 (sub_FFF06567) [Code_Near_Call]
;   <- 0xFFF06599 (sub_FFF06567) [Code_Near_Call]
;   <- 0xFFF06689 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF066A4 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF066B6 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF066BD (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF066C3 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF066C9 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF066D0 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF066D6 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF066DC (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF066E2 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF066FD (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF06716 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF0671D (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF06727 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF06731 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF06738 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF06742 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF0674C (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF06756 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF06762 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF06768 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF0676E (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF06780 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF06794 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF0679A (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF067A0 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF067A6 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF067AC (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF067B2 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF067B8 (sub_FFF0667A) [Code_Near_Call]
;   <- 0xFFF067BE (sub_FFF0667A) [Code_Near_Call]
;   ... (29 more callers)
; ============================================================================

sub_FFFFC280:
  ; XREF IN: 0xFFF05FEA(Code_Near_Call), 0xFFF06142(Code_Near_Call), 0xFFF06238(Code_Near_Call), 0xFFF06290(Code_Near_Call), 0xFFF062A3(Code_Near_Call), 0xFFF06305(Code_Near_Call), 0xFFF0630F(Code_Near_Call), 0xFFF0632D(Code_Near_Call), ... (+71)
  FFFFC280  6040              sub     #4, sp
  FFFFC282  FB5E508208        mov.l   #SCI2_BASE, r5  ; XREF OUT: 0x00088250:SCI2_BASE
  FFFFC287  F15C02            bclr    #4, 2[r5].b
loc_FFFFC28A:
  ; XREF IN: 0xFFFFC28D(Code_Near_Jump)
  FFFFC28A  F55704            btst    #7, 4[r5].b
  FFFFC28D  20FD              beq.b   loc_FFFFC28A  ; XREF OUT: 0xFFFFC28A:loc_FFFFC28A
  FFFFC28F  80D9              mov.b   r1, 3[r5]
  FFFFC291  F15F04            bclr    #7, 4[r5].b
loc_FFFFC294:
  ; XREF IN: 0xFFFFC297(Code_Near_Jump)
  FFFFC294  F55204            btst    #2, 4[r5].b
  FFFFC297  20FD              beq.b   loc_FFFFC294  ; XREF OUT: 0xFFFFC294:loc_FFFFC294
  FFFFC299  C15005            mov.b   5[r5], 4+var_4[sp]
  FFFFC29C  F15402            bset    #4, 2[r5].b
  FFFFC29F  6701              rtsd    #1
