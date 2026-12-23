; ============================================================================
; Function: sub_FFF712B7
; Address:  0xFFF712B7 - 0xFFF71302 (size=75 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF717E5 (sub_FFF71742) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF703EC (sub_FFF703EC) [Code_Near_Call]
;   -> 0xFFF71164 (sub_FFF71164) [Code_Near_Call]
;   -> 0xFFF715D5 (sub_FFF715D5) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF712B7:
  ; XREF IN: 0xFFF717E5(Code_Near_Call)
  FFF712B7  7EA6              push.l  r6
  FFF712B9  754680            mov.l   #-80h, r6
loc_FFF712BC:
  ; XREF IN: 0xFFF712E0(Code_Near_Jump)
  FFF712BC  6624              mov.l   #2, r4
  FFF712BE  6613              mov.l   #1, r3
  FFF712C0  6602              mov.l   #0, r2
  FFF712C2  75414C            mov.l   #4Ch, r1 ; 'L'
  FFF712C5  0527F1FF          bsr.a   sub_FFF703EC  ; XREF OUT: 0xFFF703EC:sub_FFF703EC
  FFF712C9  6101              cmp     #0, r1
  FFF712CB  2910              blt.b   loc_FFF712DB  ; XREF OUT: 0xFFF712DB:loc_FFF712DB
  FFF712CD  3997FE            bsr.w   sub_FFF71164  ; XREF OUT: 0xFFF71164:sub_FFF71164
  FFF712D0  6101              cmp     #0, r1
  FFF712D2  2909              blt.b   loc_FFF712DB  ; XREF OUT: 0xFFF712DB:loc_FFF712DB
  FFF712D4  390103            bsr.w   sub_FFF715D5  ; XREF OUT: 0xFFF715D5:sub_FFF715D5
  FFF712D7  6101              cmp     #0, r1
  FFF712D9  2819              bge.b   loc_FFF712F2  ; XREF OUT: 0xFFF712F2:loc_FFF712F2
loc_FFF712DB:
  ; XREF IN: 0xFFF712CB(Code_Near_Jump), 0xFFF712D2(Code_Near_Jump)
  FFF712DB  3989FE            bsr.w   sub_FFF71164  ; XREF OUT: 0xFFF71164:sub_FFF71164
  FFF712DE  6016              sub     #1, r6
  FFF712E0  21DC              bne.b   loc_FFF712BC  ; XREF OUT: 0xFFF712BC:loc_FFF712BC
  FFF712E2  FB1200CE42C0      mov.l   #-3FBD3200h, r1
  FFF712E8  055DEFFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF712EC  FB16FE            mov.l   #-2, r1
  FFF712EF  3F6601            rtsd    #4, r6-r6
loc_FFF712F2:
  ; XREF IN: 0xFFF712D9(Code_Near_Jump)
  FFF712F2  FB5E408208        mov.l   #SCI0_BASE, r5  ; XREF OUT: 0x00088240:SCI0_BASE
  FFF712F7  3C5200            mov.b   #0, 2[r5]
  FFF712FA  F85480            mov.b   #-80h, [r5]
  FFF712FD  6601              mov.l   #0, r1
  FFF712FF  3F6601            rtsd    #4, r6-r6
