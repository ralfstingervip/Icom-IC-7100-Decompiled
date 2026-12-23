; ============================================================================
; Function: sub_FFFFC7EC
; Address:  0xFFFFC7EC - 0xFFFFC82E (size=66 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF068C6 (sub_FFF067C5) [Code_Near_Call]
;   <- 0xFFFFC796 (sub_FFFFC651) [Code_Near_Call]
; Callees (4):
;   -> 0xFFFFC83B (sub_FFFFC83B) [Code_Near_Call]
;   -> 0xFFFFC18B (sub_FFFFC18B) [Code_Near_Call]
;   -> 0xFFFFC2A1 (sub_FFFFC2A1) [Code_Near_Call]
;   -> 0xFFFFC3CB (sub_FFFFC3CB) [Code_Near_Call]
; ============================================================================

sub_FFFFC7EC:
  ; XREF IN: 0xFFF068C6(Code_Near_Call), 0xFFFFC796(Code_Near_Call)
  FFFFC7EC  7EA6              push.l  r6
  FFFFC7EE  6080              sub     #8, sp
  FFFFC7F0  6601              mov.l   #0, r1
  FFFFC7F2  394900            bsr.w   sub_FFFFC83B  ; XREF OUT: 0xFFFFC83B:sub_FFFFC83B
  FFFFC7F5  6605              mov.l   #0, r5
  FFFFC7F7  8105              mov.b   r5, 8+var_4[sp]
  FFFFC7F9  C305              mov.b   r5, 8+var_8[sp]
  FFFFC7FB  754664            mov.l   #64h, r6 ; 'd'
loc_FFFFC7FE:
  ; XREF IN: 0xFFFFC829(Code_Near_Jump)
  FFFFC7FE  398DF9            bsr.w   sub_FFFFC18B  ; XREF OUT: 0xFFFFC18B:sub_FFFFC18B
  FFFFC801  39A0FA            bsr.w   sub_FFFFC2A1  ; XREF OUT: 0xFFFFC2A1:sub_FFFFC2A1
  FFFFC804  6101              cmp     #0, r1
  FFFFC806  211D              bne.b   loc_FFFFC823  ; XREF OUT: 0xFFFFC823:loc_FFFFC823
  FFFFC808  EF02              mov.l   sp, r2
  FFFFC80A  710104            add     #8+var_4, sp, r1
  FFFFC80D  39BEFB            bsr.w   sub_FFFFC3CB  ; XREF OUT: 0xFFFFC3CB:sub_FFFFC3CB
  FFFFC810  6101              cmp     #0, r1
  FFFFC812  2119              bne.b   loc_FFFFC82B  ; XREF OUT: 0xFFFFC82B:loc_FFFFC82B
  FFFFC814  B101              movu.b  8+var_4[sp], r1
  FFFFC816  5802              movu.b  8+var_8[sp], r2
  FFFFC818  FB5280020000      mov.l   #byte_280, r5  ; XREF OUT: 0x00000280:byte_280
  FFFFC81E  7F15              jsr     r5
  FFFFC820  3F6603            rtsd    #0Ch, r6-r6
loc_FFFFC823:
  ; XREF IN: 0xFFFFC806(Code_Near_Jump)
  FFFFC823  5B65              movu.b  r6, r5
  FFFFC825  6016              sub     #1, r6
  FFFFC827  6105              cmp     #0, r5
  FFFFC829  21D5              bne.b   loc_FFFFC7FE  ; XREF OUT: 0xFFFFC7FE:loc_FFFFC7FE
loc_FFFFC82B:
  ; XREF IN: 0xFFFFC812(Code_Near_Jump)
  FFFFC82B  3F6603            rtsd    #0Ch, r6-r6
