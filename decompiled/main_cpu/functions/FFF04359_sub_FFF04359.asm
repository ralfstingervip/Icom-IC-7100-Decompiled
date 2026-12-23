; ============================================================================
; Function: sub_FFF04359
; Address:  0xFFF04359 - 0xFFF0439E (size=69 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF038CA (sub_FFF037BC) [Code_Near_Call]
;   <- 0xFFF043B5 (sub_FFF0439E) [Code_Near_Call]
;   <- 0xFFF043C2 (sub_FFF0439E) [Code_Near_Call]
;   <- 0xFFF04498 (sub_FFF0439E) [Code_Near_Call]
;   <- 0xFFF044A1 (sub_FFF0439E) [Code_Near_Call]
;   <- 0xFFF044E8 (sub_FFF0439E) [Code_Near_Call]
;   <- 0xFFF044F1 (sub_FFF0439E) [Code_Near_Call]
;   <- 0xFFF1061A (sub_FFF104E2) [Code_Near_Call]
; ============================================================================

sub_FFF04359:
  ; XREF IN: 0xFFF038CA(Code_Near_Call), 0xFFF043B5(Code_Near_Call), 0xFFF043C2(Code_Near_Call), 0xFFF04498(Code_Near_Call), 0xFFF044A1(Code_Near_Call), 0xFFF044E8(Code_Near_Call), 0xFFF044F1(Code_Near_Call), 0xFFF1061A(Code_Near_Call)
  FFF04359  FB52102C0000      mov.l   #byte_2C10, r5  ; XREF OUT: 0x00002C10:byte_2C10
  FFF0435F  B8D2              movu.w  4[r5], r2
  FFF04361  75525A            cmp     #5Ah, r2 ; 'Z'
  FFF04364  291E              blt.b   loc_FFF04382  ; XREF OUT: 0xFFF04382:loc_FFF04382
  FFF04366  75525F            cmp     #5Fh, r2 ; '_'
  FFF04369  2A19              bgt.b   loc_FFF04382  ; XREF OUT: 0xFFF04382:loc_FFF04382
  FFF0436B  7124A6            add     #-5Ah, r2, r4
  FFF0436E  5B44              movu.b  r4, r4
  FFF04370  6632              mov.l   #3, r2
  FFF04372  EF45              mov.l   r4, r5
  FFF04374  FC2325            div     r2, r5
  FFF04377  4F25              mul     r2, r5
  FFF04379  FF0354            sub     r5, r4, r3
  FFF0437C  FC2324            div     r2, r4
  FFF0437F  EF45              mov.l   r4, r5
  FFF04381  0E                bra.s   loc_FFF04387  ; XREF OUT: 0xFFF04387:loc_FFF04387
loc_FFF04382:
  ; XREF IN: 0xFFF04364(Code_Near_Jump), 0xFFF04369(Code_Near_Jump)
  FFF04382  71239C            add     #-64h, r2, r3
  FFF04385  6625              mov.l   #2, r5
loc_FFF04387:
  ; XREF IN: 0xFFF04381(Code_Near_Jump)
  FFF04387  5B54              movu.b  r5, r4
  FFF04389  5B15              movu.b  r1, r5
  FFF0438B  6364              mul     #6, r4
  FFF0438D  6335              mul     #3, r5
  FFF0438F  5B33              movu.b  r3, r3
  FFF04391  4B35              add     r3, r5
  FFF04393  FB120ED50000      mov.l   #byte_D50E, r1  ; XREF OUT: 0x0000D50E:byte_D50E
  FFF04399  4B54              add     r5, r4
  FFF0439B  4B41              add     r4, r1
  FFF0439D  02                rts
