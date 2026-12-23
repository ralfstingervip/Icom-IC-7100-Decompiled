; ============================================================================
; Function: sub_FFF6FD3E
; Address:  0xFFF6FD3E - 0xFFF6FD88 (size=74 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6F616 (sub_FFF6F593) [Code_Near_Call]
;   <- 0xFFF6F817 (sub_FFF6F7EF) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF6FC00 (sub_FFF6FC00) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Jump]
; ============================================================================

sub_FFF6FD3E:
  ; XREF IN: 0xFFF6F616(Code_Near_Call), 0xFFF6F817(Code_Near_Jump)
  FFF6FD3E  7EA6              push.l  r6
  FFF6FD40  5B16              movu.b  r1, r6
  FFF6FD42  6106              cmp     #0, r6
  FFF6FD44  2119              bne.b   loc_FFF6FD5D  ; XREF OUT: 0xFFF6FD5D:loc_FFF6FD5D
  FFF6FD46  05B15FFC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6FD4A  FB4297270100      mov.l   #byte_12797, r4  ; XREF OUT: 0x00012797:byte_12797
  FFF6FD50  C346              mov.b   r6, [r4]
  FFF6FD52  FB4296270100      mov.l   #byte_12796, r4  ; XREF OUT: 0x00012796:byte_12796
  FFF6FD58  F84400            mov.b   #0, [r4]
  FFF6FD5B  2E27              bra.b   loc_FFF6FD82  ; XREF OUT: 0xFFF6FD82:loc_FFF6FD82
loc_FFF6FD5D:
  ; XREF IN: 0xFFF6FD44(Code_Near_Jump)
  FFF6FD5D  6601              mov.l   #0, r1
  FFF6FD5F  6126              cmp     #2, r6
  FFF6FD61  19                bne.s   loc_FFF6FD6A  ; XREF OUT: 0xFFF6FD6A:loc_FFF6FD6A
  FFF6FD62  FB4298270100      mov.l   #byte_12798, r4  ; XREF OUT: 0x00012798:byte_12798
  FFF6FD68  5841              movu.b  [r4], r1
loc_FFF6FD6A:
  ; XREF IN: 0xFFF6FD61(Code_Near_Jump)
  FFF6FD6A  3996FE            bsr.w   sub_FFF6FC00  ; XREF OUT: 0xFFF6FC00:sub_FFF6FC00
  FFF6FD6D  058A5FFC          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF6FD71  FB4297270100      mov.l   #byte_12797, r4  ; XREF OUT: 0x00012797:byte_12797
  FFF6FD77  C346              mov.b   r6, [r4]
  FFF6FD79  FB4296270100      mov.l   #byte_12796, r4  ; XREF OUT: 0x00012796:byte_12796
  FFF6FD7F  F844FF            mov.b   #-1, [r4]
loc_FFF6FD82:
  ; XREF IN: 0xFFF6FD5B(Code_Near_Jump)
  FFF6FD82  7EB6              pop     r6
  FFF6FD84  04905FFC          bra.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
