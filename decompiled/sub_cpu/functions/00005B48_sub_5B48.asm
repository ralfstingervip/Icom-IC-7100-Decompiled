; ============================================================================
; Function: sub_5B48
; Address:  0x00005B48 - 0x00005B64 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0x00004B24 (sub_4272) [Code_Near_Call]
; Callees (2):
;   -> 0x000044F4 (sub_44F4) [Code_Near_Call]
;   -> 0x00005A8E (sub_5A8E) [Code_Near_Call]
; ============================================================================

sub_5B48:
  ; XREF IN: 0x00004B24(Code_Near_Call)
  00005B48  6A10E1D77330      btst    #3, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  00005B4E  4712              beq     locret_5B62:8  ; XREF OUT: 0x00005B62:locret_5B62
  00005B50  6A08E1DA          mov.b   @0xFFFFE1DA:16, r0l  ; XREF OUT: 0xFFFFE1DA
  00005B54  4A0C              bpl     locret_5B62:8  ; XREF OUT: 0x00005B62:locret_5B62
  00005B56  5E0044F4          jsr     sub_44F4:24  ; XREF OUT: 0x000044F4:sub_44F4
  00005B5A  0C88              mov.b   r0l, r0l
  00005B5C  4604              bne     locret_5B62:8  ; XREF OUT: 0x00005B62:locret_5B62
  00005B5E  5E005A8E          jsr     sub_5A8E:24  ; XREF OUT: 0x00005A8E:sub_5A8E
locret_5B62:
  ; XREF IN: 0x00005B4E(Code_Near_Jump), 0x00005B54(Code_Near_Jump), 0x00005B5C(Code_Near_Jump)
  00005B62  5470              rts
