; ============================================================================
; Function: sub_FFF25D0C
; Address:  0xFFF25D0C - 0xFFF25D2F (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2666F (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1ED5E (sub_FFF1ED5E) [Code_Near_Call]
; ============================================================================

sub_FFF25D0C:
  ; XREF IN: 0xFFF2666F(Code_Near_Call)
  FFF25D0C  7EA6              push.l  r6
  FFF25D0E  5B16              movu.b  r1, r6
  FFF25D10  054E90FF          bsr.a   sub_FFF1ED5E  ; XREF OUT: 0xFFF1ED5E:sub_FFF1ED5E
  FFF25D14  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25D1A  6106              cmp     #0, r6
  FFF25D1C  1A                bne.s   loc_FFF25D26  ; XREF OUT: 0xFFF25D26:loc_FFF25D26
  FFF25D1D  7C01              btst    #0, r1
  FFF25D1F  FCF55231          bmgeu   #5, 31h[r5].b
  FFF25D23  3F6601            rtsd    #4, r6-r6
loc_FFF25D26:
  ; XREF IN: 0xFFF25D1C(Code_Near_Jump)
  FFF25D26  7C01              btst    #0, r1
  FFF25D28  FCE9522A          bmgeu   #2, 2Ah[r5].b
  FFF25D2C  3F6601            rtsd    #4, r6-r6
