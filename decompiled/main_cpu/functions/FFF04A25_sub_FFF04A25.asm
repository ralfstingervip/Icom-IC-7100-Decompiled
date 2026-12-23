; ============================================================================
; Function: sub_FFF04A25
; Address:  0xFFF04A25 - 0xFFF04A69 (size=68 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF039DB (sub_FFF039D9) [Code_Near_Call]
;   <- 0xFFF1B857 (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1B9EE (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1BA24 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1BA4A (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1BAAB (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1BAFA (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF04A25:
  ; XREF IN: 0xFFF039DB(Code_Near_Call), 0xFFF1B857(Code_Near_Call), 0xFFF1B9EE(Code_Near_Call), 0xFFF1BA24(Code_Near_Call), 0xFFF1BA4A(Code_Near_Call), 0xFFF1BAAB(Code_Near_Call), 0xFFF1BAFA(Code_Near_Call)
  FFF04A25  7EA6              push.l  r6
  FFF04A27  6605              mov.l   #0, r5
  FFF04A29  735100FC01        add     #1FC00h, r5, r1
  FFF04A2E  FB62F66FF9FF      mov.l   #unk_FFF96FF6, r6  ; XREF OUT: 0xFFF96FF6:unk_FFF96FF6
  FFF04A34  FB2255D40000      mov.l   #byte_D455, r2  ; XREF OUT: 0x0000D455:byte_D455
  FFF04A3A  4351              sub     r5, r1
  FFF04A3C  7543F8            mov.l   #-8, r3
  FFF04A3F  056F2B01          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF04A43  71657E            add     #7Eh, r6, r5 ; '~'
  FFF04A46  6643              mov.l   #4, r3
  FFF04A48  FB42D3D40000      mov.l   #byte_D4D3, r4  ; XREF OUT: 0x0000D4D3:byte_D4D3
loc_FFF04A4E:
  ; XREF IN: 0xFFF04A56(Code_Near_Jump)
  FFF04A4E  C054              mov.b   [r5], [r4]
  FFF04A50  6235              add     #3, r5
  FFF04A52  6234              add     #3, r4
  FFF04A54  6013              sub     #1, r3
  FFF04A56  21F8              bne.b   loc_FFF04A4E  ; XREF OUT: 0xFFF04A4E:loc_FFF04A4E
  FFF04A58  FB52AFD40000      mov.l   #byte_D4AF, r5  ; XREF OUT: 0x0000D4AF:byte_D4AF
  FFF04A5E  C5655D03          mov.b   5Dh[r6], 3[r5]
  FFF04A62  C5655E04          mov.b   5Eh[r6], 4[r5]
  FFF04A66  3F6601            rtsd    #4, r6-r6
