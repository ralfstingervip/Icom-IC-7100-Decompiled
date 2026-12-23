; ============================================================================
; Function: sub_FFF4B230
; Address:  0xFFF4B230 - 0xFFF4B276 (size=70 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF2B395 (sub_FFF2B301) [Code_Near_Call]
;   <- 0xFFF2C247 (sub_FFF2C1F5) [Code_Near_Call]
;   <- 0xFFF2C9DC (sub_FFF2C9AD) [Code_Near_Call]
;   <- 0xFFF2C9FB (sub_FFF2C9ED) [Code_Near_Jump]
;   <- 0xFFF2F5C5 (sub_FFF2F4CF) [Code_Near_Call]
; ============================================================================

sub_FFF4B230:
  ; XREF IN: 0xFFF2B395(Code_Near_Call), 0xFFF2C247(Code_Near_Call), 0xFFF2C9DC(Code_Near_Call), 0xFFF2C9FB(Code_Near_Jump), 0xFFF2F5C5(Code_Near_Call)
  FFF4B230  7EA6              push.l  r6
  FFF4B232  6603              mov.l   #0, r3
  FFF4B234  5B26              movu.b  r2, r6
  FFF4B236  711F01            add     #1, r1, r15
loc_FFF4B239:
  ; XREF IN: 0xFFF4B271(Code_Near_Jump)
  FFF4B239  6602              mov.l   #0, r2
  FFF4B23B  EF35              mov.l   r3, r5
  FFF4B23D  FB429C3DF8FF      mov.l   #unk_FFF83D9C, r4  ; XREF OUT: 0xFFF83D9C:unk_FFF83D9C
  FFF4B243  76156804          mul     #468h, r5
  FFF4B247  4B54              add     r5, r4
loc_FFF4B249:
  ; XREF IN: 0xFFF4B269(Code_Near_Jump)
  FFF4B249  4446              cmp     [r4], r6
  FFF4B24B  2115              bne.b   loc_FFF4B260  ; XREF OUT: 0xFFF4B260:loc_FFF4B260
  FFF4B24D  6103              cmp     #0, r3
  FFF4B24F  1D                bne.s   loc_FFF4B254  ; XREF OUT: 0xFFF4B254:loc_FFF4B254
  FFF4B250  F8142F            mov.b   #2Fh, [r1] ; '/'
  FFF4B253  0C                bra.s   loc_FFF4B257  ; XREF OUT: 0xFFF4B257:loc_FFF4B257
loc_FFF4B254:
  ; XREF IN: 0xFFF4B24F(Code_Near_Jump)
  FFF4B254  F8145C            mov.b   #5Ch, [r1] ; '\'
loc_FFF4B257:
  ; XREF IN: 0xFFF4B253(Code_Near_Jump)
  FFF4B257  712521            add     #21h, r2, r5 ; '!'
  FFF4B25A  C3F5              mov.b   r5, [r15]
  FFF4B25C  6623              mov.l   #2, r3
  FFF4B25E  2E0D              bra.b   loc_FFF4B26B  ; XREF OUT: 0xFFF4B26B:loc_FFF4B26B
loc_FFF4B260:
  ; XREF IN: 0xFFF4B24B(Code_Near_Jump)
  FFF4B260  6212              add     #1, r2
  FFF4B262  5B22              movu.b  r2, r2
  FFF4B264  62C4              add     #0Ch, r4
  FFF4B266  75525E            cmp     #5Eh, r2 ; '^'
  FFF4B269  29E0              blt.b   loc_FFF4B249  ; XREF OUT: 0xFFF4B249:loc_FFF4B249
loc_FFF4B26B:
  ; XREF IN: 0xFFF4B25E(Code_Near_Jump)
  FFF4B26B  6213              add     #1, r3
  FFF4B26D  5B33              movu.b  r3, r3
  FFF4B26F  6123              cmp     #2, r3
  FFF4B271  29C8              blt.b   loc_FFF4B239  ; XREF OUT: 0xFFF4B239:loc_FFF4B239
  FFF4B273  3F6601            rtsd    #4, r6-r6
