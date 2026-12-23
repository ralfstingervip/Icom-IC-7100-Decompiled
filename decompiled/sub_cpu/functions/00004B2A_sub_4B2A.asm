; ============================================================================
; Function: sub_4B2A
; Address:  0x00004B2A - 0x00004B84 (size=90 bytes, chunks=1)
; Callers (1):
;   <- 0x00004C7A (sub_4C4C) [Code_Near_Call]
; ============================================================================

sub_4B2A:
  ; XREF IN: 0x00004C7A(Code_Near_Call)
  00004B2A  01106DF2          stm.l   er2-er3, @-sp
  00004B2E  0F92              mov.l   er1, er2
  00004B30  7FE27220          bclr    #2, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004B34  A001              cmp.b   #1, r0h
  00004B36  4736              beq     loc_4B6E:8  ; XREF OUT: 0x00004B6E:loc_4B6E
  00004B38  A002              cmp.b   #2, r0h
  00004B3A  4720              beq     loc_4B5C:8  ; XREF OUT: 0x00004B5C:loc_4B5C
  00004B3C  A003              cmp.b   #3, r0h
  00004B3E  4710              beq     loc_4B50:8  ; XREF OUT: 0x00004B50:loc_4B50
  00004B40  A004              cmp.b   #4, r0h
  00004B42  4636              bne     loc_4B7A:8  ; XREF OUT: 0x00004B7A:loc_4B7A
  00004B44  7A0300005FA8      mov.l   #0x5FA8, er3
  00004B4A  5D30              jsr     @er3  ; XREF OUT: 0x00005FA8:sub_5FA8
  00004B4C  6C28              mov.b   @er2+, r0l
  00004B4E  4006              bra     loc_4B56:8  ; XREF OUT: 0x00004B56:loc_4B56
loc_4B50:
  ; XREF IN: 0x00004B3E(Code_Near_Jump)
  00004B50  7A0300005FA8      mov.l   #0x5FA8, er3
loc_4B56:
  ; XREF IN: 0x00004B4E(Code_Near_Jump)
  00004B56  5D30              jsr     @er3
  00004B58  6C28              mov.b   @er2+, r0l
  00004B5A  4006              bra     loc_4B62:8  ; XREF OUT: 0x00004B62:loc_4B62
loc_4B5C:
  ; XREF IN: 0x00004B3A(Code_Near_Jump)
  00004B5C  7A0300005FA8      mov.l   #0x5FA8, er3
loc_4B62:
  ; XREF IN: 0x00004B5A(Code_Near_Jump)
  00004B62  5D30              jsr     @er3
  00004B64  6828              mov.b   @er2, r0l
  00004B66  5D30              jsr     @er3
  00004B68  6E280001          mov.b   @(1:16,er2), r0l
  00004B6C  400A              bra     loc_4B78:8  ; XREF OUT: 0x00004B78:loc_4B78
loc_4B6E:
  ; XREF IN: 0x00004B36(Code_Near_Jump)
  00004B6E  7A0300005FA8      mov.l   #0x5FA8, er3
  00004B74  5D30              jsr     @er3  ; XREF OUT: 0x00005FA8:sub_5FA8
  00004B76  6828              mov.b   @er2, r0l
loc_4B78:
  ; XREF IN: 0x00004B6C(Code_Near_Jump)
  00004B78  5D30              jsr     @er3
loc_4B7A:
  ; XREF IN: 0x00004B42(Code_Near_Jump)
  00004B7A  7FE27020          bset    #2, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004B7E  01106D73          ldm.l   @sp+, er2-er3
  00004B82  5470              rts
