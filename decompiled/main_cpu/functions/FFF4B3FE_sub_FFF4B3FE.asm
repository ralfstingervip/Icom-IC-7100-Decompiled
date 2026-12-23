; ============================================================================
; Function: sub_FFF4B3FE
; Address:  0xFFF4B3FE - 0xFFF4B45C (size=94 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF30121 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF4B462 (sub_FFF4B45C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4B3E8 (sub_FFF4B3E8) [Code_Near_Call]
; ============================================================================

sub_FFF4B3FE:
  ; XREF IN: 0xFFF30121(Code_Near_Call), 0xFFF4B462(Code_Near_Call)
  FFF4B3FE  7EA6              push.l  r6
  FFF4B400  EF16              mov.l   r1, r6
  FFF4B402  39E6FF            bsr.w   sub_FFF4B3E8  ; XREF OUT: 0xFFF4B3E8:sub_FFF4B3E8
  FFF4B405  6101              cmp     #0, r1
  FFF4B407  2152              bne.b   loc_FFF4B459  ; XREF OUT: 0xFFF4B459:loc_FFF4B459
  FFF4B409  716104            add     #4, r6, r1
  FFF4B40C  39DCFF            bsr.w   sub_FFF4B3E8  ; XREF OUT: 0xFFF4B3E8:sub_FFF4B3E8
  FFF4B40F  6101              cmp     #0, r1
  FFF4B411  2148              bne.b   loc_FFF4B459  ; XREF OUT: 0xFFF4B459:loc_FFF4B459
  FFF4B413  A8E5              mov.l   8[r6], r5
  FFF4B415  7405FFFFFF7F      cmp     #7FFFFFFFh, r5
  FFF4B41B  2139              bne.b   loc_FFF4B454  ; XREF OUT: 0xFFF4B454:loc_FFF4B454
  FFF4B41D  B9E5              movu.w  0Ch[r6], r5
  FFF4B41F  7705FFFF00        cmp     #0FFFFh, r5
  FFF4B424  2130              bne.b   loc_FFF4B454  ; XREF OUT: 0xFFF4B454:loc_FFF4B454
  FFF4B426  B9ED              movu.w  0Eh[r6], r5
  FFF4B428  7705FFFF00        cmp     #0FFFFh, r5
  FFF4B42D  2127              bne.b   loc_FFF4B454  ; XREF OUT: 0xFFF4B454:loc_FFF4B454
  FFF4B42F  6623              mov.l   #2, r3
  FFF4B431  716410            add     #10h, r6, r4
loc_FFF4B434:
  ; XREF IN: 0xFFF4B43F(Code_Near_Jump)
  FFF4B434  5845              movu.b  [r4], r5
  FFF4B436  7555FF            cmp     #-1, r5
  FFF4B439  211B              bne.b   loc_FFF4B454  ; XREF OUT: 0xFFF4B454:loc_FFF4B454
  FFF4B43B  6214              add     #1, r4
  FFF4B43D  6013              sub     #1, r3
  FFF4B43F  21F5              bne.b   loc_FFF4B434  ; XREF OUT: 0xFFF4B434:loc_FFF4B434
  FFF4B441  75432B            mov.l   #2Bh, r3 ; '+'
  FFF4B444  716417            add     #17h, r6, r4
loc_FFF4B447:
  ; XREF IN: 0xFFF4B451(Code_Near_Jump)
  FFF4B447  5845              movu.b  [r4], r5
  FFF4B449  755520            cmp     #20h, r5 ; ' '
  FFF4B44C  18                bne.s   loc_FFF4B454  ; XREF OUT: 0xFFF4B454:loc_FFF4B454
  FFF4B44D  6214              add     #1, r4
  FFF4B44F  6013              sub     #1, r3
  FFF4B451  21F6              bne.b   loc_FFF4B447  ; XREF OUT: 0xFFF4B447:loc_FFF4B447
  FFF4B453  0E                bra.s   loc_FFF4B459  ; XREF OUT: 0xFFF4B459:loc_FFF4B459
loc_FFF4B454:
  ; XREF IN: 0xFFF4B41B(Code_Near_Jump), 0xFFF4B424(Code_Near_Jump), 0xFFF4B42D(Code_Near_Jump), 0xFFF4B439(Code_Near_Jump), 0xFFF4B44C(Code_Near_Jump)
  FFF4B454  6611              mov.l   #1, r1
  FFF4B456  3F6601            rtsd    #4, r6-r6
loc_FFF4B459:
  ; XREF IN: 0xFFF4B407(Code_Near_Jump), 0xFFF4B411(Code_Near_Jump), 0xFFF4B453(Code_Near_Jump)
  FFF4B459  3F6601            rtsd    #4, r6-r6
