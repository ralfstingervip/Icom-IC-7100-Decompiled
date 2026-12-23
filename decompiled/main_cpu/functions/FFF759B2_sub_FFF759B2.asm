; ============================================================================
; Function: sub_FFF759B2
; Address:  0xFFF759B2 - 0xFFF759EE (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF764B4 (sub_FFF7644F) [Code_Near_Call]
; ============================================================================

sub_FFF759B2:
  ; XREF IN: 0xFFF764B4(Code_Near_Call)
  FFF759B2  7124F7            add     #-9, r2, r4
  FFF759B5  EF13              mov.l   r1, r3
  FFF759B7  FD6243            shll    r4, r3
  FFF759BA  6192              cmp     #9, r2
  FFF759BC  2B0E              ble.b   loc_FFF759CA  ; XREF OUT: 0xFFF759CA:loc_FFF759CA
  FFF759BE  EF35              mov.l   r3, r5
  FFF759C0  FD6045            shlr    r4, r5
  FFF759C3  4715              cmp     r1, r5
  FFF759C5  2205              bgeu.b  loc_FFF759CA  ; XREF OUT: 0xFFF759CA:loc_FFF759CA
  FFF759C7  FB36FF            mov.l   #-1, r3
loc_FFF759CA:
  ; XREF IN: 0xFFF759BC(Code_Near_Jump), 0xFFF759C5(Code_Near_Jump)
  FFF759CA  EF21              mov.l   r2, r1
  FFF759CC  FB52487EF8FF      mov.l   #unk_FFF87E48, r5  ; XREF OUT: 0xFFF87E48:unk_FFF87E48
  FFF759D2  6C22              shll    #2, r2
  FFF759D4  4B25              add     r2, r5
  FFF759D6  7155DC            add     #-24h, r5, r5
  FFF759D9  2E10              bra.b   loc_FFF759E9  ; XREF OUT: 0xFFF759E9:loc_FFF759E9
loc_FFF759DB:
  ; XREF IN: 0xFFF759EB(Code_Near_Jump)
  FFF759DB  EC54              mov.l   [r5], r4
  FFF759DD  6104              cmp     #0, r4
  FFF759DF  200E              beq.b   loc_FFF759ED  ; XREF OUT: 0xFFF759ED:loc_FFF759ED
  FFF759E1  4734              cmp     r3, r4
  FFF759E3  240A              bgtu.b  loc_FFF759ED  ; XREF OUT: 0xFFF759ED:loc_FFF759ED
  FFF759E5  6211              add     #1, r1
  FFF759E7  6245              add     #4, r5
loc_FFF759E9:
  ; XREF IN: 0xFFF759D9(Code_Near_Jump)
  FFF759E9  61F1              cmp     #0Fh, r1
  FFF759EB  29F0              blt.b   loc_FFF759DB  ; XREF OUT: 0xFFF759DB:loc_FFF759DB
loc_FFF759ED:
  ; XREF IN: 0xFFF759DF(Code_Near_Jump), 0xFFF759E3(Code_Near_Jump)
  FFF759ED  02                rts
