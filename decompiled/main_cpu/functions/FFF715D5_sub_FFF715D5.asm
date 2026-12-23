; ============================================================================
; Function: sub_FFF715D5
; Address:  0xFFF715D5 - 0xFFF71609 (size=52 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF712D4 (sub_FFF712B7) [Code_Near_Call]
;   <- 0xFFF71355 (sub_FFF71349) [Code_Near_Call]
;   <- 0xFFF7140F (sub_FFF71378) [Code_Near_Call]
;   <- 0xFFF714B3 (sub_FFF71491) [Code_Near_Call]
;   <- 0xFFF71525 (sub_FFF714F7) [Code_Near_Call]
;   <- 0xFFF715AB (sub_FFF715A6) [Code_Near_Call]
;   <- 0xFFF71646 (sub_FFF71609) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF706AD (sub_FFF706AD) [Code_Near_Call]
;   -> 0xFFF70372 (sub_FFF70372) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF715D5:
  ; XREF IN: 0xFFF712D4(Code_Near_Call), 0xFFF71355(Code_Near_Call), 0xFFF7140F(Code_Near_Call), 0xFFF714B3(Code_Near_Call), 0xFFF71525(Code_Near_Call), 0xFFF715AB(Code_Near_Call), 0xFFF71646(Code_Near_Call)
  FFF715D5  7EA6              push.l  r6
  FFF715D7  FB6E50C300        mov.l   #byte_C350, r6  ; XREF OUT: 0x0000C350:byte_C350
loc_FFF715DC:
  ; XREF IN: 0xFFF715F2(Code_Near_Jump)
  FFF715DC  7542FF            mov.l   #-1, r2
  FFF715DF  6611              mov.l   #1, r1
  FFF715E1  05CCF0FF          bsr.a   sub_FFF706AD  ; XREF OUT: 0xFFF706AD:sub_FFF706AD
  FFF715E5  6101              cmp     #0, r1
  FFF715E7  281D              bge.b   loc_FFF71604  ; XREF OUT: 0xFFF71604:loc_FFF71604
  FFF715E9  754119            mov.l   #19h, r1
  FFF715EC  0586EDFF          bsr.a   sub_FFF70372  ; XREF OUT: 0xFFF70372:sub_FFF70372
  FFF715F0  6016              sub     #1, r6
  FFF715F2  21EA              bne.b   loc_FFF715DC  ; XREF OUT: 0xFFF715DC:loc_FFF715DC
  FFF715F4  FB1200D544C0      mov.l   #-3FBB2B00h, r1
  FFF715FA  054BECFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF715FE  FB16FE            mov.l   #-2, r1
  FFF71601  3F6601            rtsd    #4, r6-r6
loc_FFF71604:
  ; XREF IN: 0xFFF715E7(Code_Near_Jump)
  FFF71604  6601              mov.l   #0, r1
  FFF71606  3F6601            rtsd    #4, r6-r6
