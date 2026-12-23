; ============================================================================
; Function: sub_FFF4A252
; Address:  0xFFF4A252 - 0xFFF4A2BD (size=107 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF3CD36 (sub_FFF3CD36) [Code_Near_Jump]
;   <- 0xFFF4689E (sub_FFF466A9) [Code_Near_Call]
;   <- 0xFFF47474 (sub_FFF47422) [Code_Near_Jump]
;   <- 0xFFF47963 (sub_FFF47935) [Code_Near_Jump]
;   <- 0xFFF4EAA2 (sub_FFF4E93D) [Code_Near_Call]
;   <- 0xFFF4EAE2 (sub_FFF4E93D) [Code_Near_Call]
;   <- 0xFFF4EE0A (sub_FFF4EE03) [Code_Near_Jump]
; ============================================================================

sub_FFF4A252:
  ; XREF IN: 0xFFF3CD36(Code_Near_Jump), 0xFFF4689E(Code_Near_Call), 0xFFF47474(Code_Near_Jump), 0xFFF47963(Code_Near_Jump), 0xFFF4EAA2(Code_Near_Call), 0xFFF4EAE2(Code_Near_Call), 0xFFF4EE0A(Code_Near_Jump)
  FFF4A252  FB52E1E90000      mov.l   #byte_E9E1, r5  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF4A258  F457              btst    #7, [r5].b
  FFF4A25A  14                beq.s   loc_FFF4A25E  ; XREF OUT: 0xFFF4A25E:loc_FFF4A25E
  FFF4A25B  6605              mov.l   #0, r5
  FFF4A25D  0A                bra.s   loc_FFF4A267  ; XREF OUT: 0xFFF4A267:loc_FFF4A267
loc_FFF4A25E:
  ; XREF IN: 0xFFF4A25A(Code_Near_Jump)
  FFF4A25E  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4A264  594596            movu.b  96h[r4], r5
loc_FFF4A267:
  ; XREF IN: 0xFFF4A25D(Code_Near_Jump)
  FFF4A267  6115              cmp     #1, r5
  FFF4A269  2020              beq.b   loc_FFF4A289  ; XREF OUT: 0xFFF4A289:loc_FFF4A289
  FFF4A26B  6125              cmp     #2, r5
  FFF4A26D  2020              beq.b   loc_FFF4A28D  ; XREF OUT: 0xFFF4A28D:loc_FFF4A28D
  FFF4A26F  6135              cmp     #3, r5
  FFF4A271  2020              beq.b   loc_FFF4A291  ; XREF OUT: 0xFFF4A291:loc_FFF4A291
  FFF4A273  6145              cmp     #4, r5
  FFF4A275  2021              beq.b   loc_FFF4A296  ; XREF OUT: 0xFFF4A296:loc_FFF4A296
  FFF4A277  6155              cmp     #5, r5
  FFF4A279  2022              beq.b   loc_FFF4A29B  ; XREF OUT: 0xFFF4A29B:loc_FFF4A29B
  FFF4A27B  6165              cmp     #6, r5
  FFF4A27D  2023              beq.b   loc_FFF4A2A0  ; XREF OUT: 0xFFF4A2A0:loc_FFF4A2A0
  FFF4A27F  6175              cmp     #7, r5
  FFF4A281  2025              beq.b   loc_FFF4A2A6  ; XREF OUT: 0xFFF4A2A6:loc_FFF4A2A6
  FFF4A283  6185              cmp     #8, r5
  FFF4A285  2026              beq.b   loc_FFF4A2AB  ; XREF OUT: 0xFFF4A2AB:loc_FFF4A2AB
  FFF4A287  2E29              bra.b   loc_FFF4A2B0  ; XREF OUT: 0xFFF4A2B0:loc_FFF4A2B0
loc_FFF4A289:
  ; XREF IN: 0xFFF4A269(Code_Near_Jump)
  FFF4A289  6655              mov.l   #5, r5
  FFF4A28B  2E27              bra.b   loc_FFF4A2B2  ; XREF OUT: 0xFFF4A2B2:loc_FFF4A2B2
loc_FFF4A28D:
  ; XREF IN: 0xFFF4A26D(Code_Near_Jump)
  FFF4A28D  66A5              mov.l   #0Ah, r5
  FFF4A28F  2E23              bra.b   loc_FFF4A2B2  ; XREF OUT: 0xFFF4A2B2:loc_FFF4A2B2
loc_FFF4A291:
  ; XREF IN: 0xFFF4A271(Code_Near_Jump)
  FFF4A291  75451E            mov.l   #1Eh, r5
  FFF4A294  2E1E              bra.b   loc_FFF4A2B2  ; XREF OUT: 0xFFF4A2B2:loc_FFF4A2B2
loc_FFF4A296:
  ; XREF IN: 0xFFF4A275(Code_Near_Jump)
  FFF4A296  75453C            mov.l   #3Ch, r5 ; '<'
  FFF4A299  2E19              bra.b   loc_FFF4A2B2  ; XREF OUT: 0xFFF4A2B2:loc_FFF4A2B2
loc_FFF4A29B:
  ; XREF IN: 0xFFF4A279(Code_Near_Jump)
  FFF4A29B  7545B4            mov.l   #-4Ch, r5
  FFF4A29E  2E14              bra.b   loc_FFF4A2B2  ; XREF OUT: 0xFFF4A2B2:loc_FFF4A2B2
loc_FFF4A2A0:
  ; XREF IN: 0xFFF4A27D(Code_Near_Jump)
  FFF4A2A0  FB5A2C01          mov.l   #12Ch, r5
  FFF4A2A4  2E0E              bra.b   loc_FFF4A2B2  ; XREF OUT: 0xFFF4A2B2:loc_FFF4A2B2
loc_FFF4A2A6:
  ; XREF IN: 0xFFF4A281(Code_Near_Jump)
  FFF4A2A6  FB5A5802          mov.l   #258h, r5
  FFF4A2AA  08                bra.s   loc_FFF4A2B2  ; XREF OUT: 0xFFF4A2B2:loc_FFF4A2B2
loc_FFF4A2AB:
  ; XREF IN: 0xFFF4A285(Code_Near_Jump)
  FFF4A2AB  FB5A0807          mov.l   #708h, r5
  FFF4A2AF  0B                bra.s   loc_FFF4A2B2  ; XREF OUT: 0xFFF4A2B2:loc_FFF4A2B2
loc_FFF4A2B0:
  ; XREF IN: 0xFFF4A287(Code_Near_Jump)
  FFF4A2B0  6605              mov.l   #0, r5
loc_FFF4A2B2:
  ; XREF IN: 0xFFF4A28B(Code_Near_Jump), 0xFFF4A28F(Code_Near_Jump), 0xFFF4A294(Code_Near_Jump), 0xFFF4A299(Code_Near_Jump), 0xFFF4A29E(Code_Near_Jump), 0xFFF4A2A4(Code_Near_Jump), 0xFFF4A2AA(Code_Near_Jump), 0xFFF4A2AF(Code_Near_Jump)
  FFF4A2B2  EF54              mov.l   r5, r4
  FFF4A2B4  FB52D03F0000      mov.l   #byte_3FD0, r5  ; XREF OUT: 0x00003FD0:byte_3FD0
  FFF4A2BA  D354              mov.w   r4, [r5]
  FFF4A2BC  02                rts
