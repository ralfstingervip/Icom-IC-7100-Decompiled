; ============================================================================
; Function: sub_2106A
; Address:  0x0002106A - 0x000210AF (size=69 bytes, chunks=1)
; Callers (6):
;   <- 0x00021328 (sub_210AF) [Code_Near_Call]
;   <- 0x00021333 (sub_210AF) [Code_Near_Call]
;   <- 0x00021458 (sub_213DB) [Code_Near_Call]
;   <- 0x00021487 (sub_213DB) [Code_Near_Call]
;   <- 0x0002171B (sub_21602) [Code_Near_Call]
;   <- 0x0002174A (sub_21602) [Code_Near_Call]
; Callees (1):
;   -> 0x0002410F (sub_2410F) [Code_Near_Call]
; ============================================================================

sub_2106A:
  ; XREF IN: 0x00021328(Code_Near_Call), 0x00021333(Code_Near_Call), 0x00021458(Code_Near_Call), 0x00021487(Code_Near_Call), 0x0002171B(Code_Near_Call), 0x0002174A(Code_Near_Call)
  0002106A  76FFC598          mov     #-3Bh, AR1
  0002106E  125490            cmp     T1 < AR1, TC1
  00021071  2286              mov     AR0, T2
  00021073  5166              || psh T2
  00021075  046427            bcc     loc_2109F, TC1  ; XREF OUT: 0x0002109F:loc_2109F
  00021078  040424            bcc     loc_2109F, T0 == #0  ; XREF OUT: 0x0002109F:loc_2109F
  0002107B  7B001E55          add     #1Eh, T1
  0002107F  3C58              mov     #5, AR0
  00021081  6C02410F          call    sub_2410F  ; XREF OUT: 0x0002410F:sub_2410F
  00021085  2261              mov     T2, AC1
  00021087  2240              mov     T0, AC0
  00021089  2410              add     AC1, AC0
  0002108B  100510            sfts    AC0, #16
  0002108E  76780098          mov     #7800h, AR1
  00021092  4504              || mov hi(AC0), T0
  00021094  129840            cmp     AR1 >= T0, TC1
  00021097  6564              bcc     loc_210A3, TC1  ; XREF OUT: 0x000210A3:loc_210A3
  00021099  76780008          mov     #7800h, AC0
  0002109D  4A0A              b       loc_210A9  ; XREF OUT: 0x000210A9:loc_210A9
loc_2109F:
  ; XREF IN: 0x00021075(Code_Near_Jump), 0x00021078(Code_Near_Jump)
  0002109F  76880048          mov     #-7800h, T0
loc_210A3:
  ; XREF IN: 0x00021097(Code_Near_Jump)
  000210A3  3C09              mov     #0, AR1
  000210A5  2240              mov     T0, AC0
  000210A7  2E90              max     AR1, AC0
loc_210A9:
  ; XREF IN: 0x0002109D(Code_Near_Jump)
  000210A9  5062              pop     T2
  000210AB  2204              mov     AC0, T0
  000210AD  4804              ret
