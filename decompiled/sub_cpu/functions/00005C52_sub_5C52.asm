; ============================================================================
; Function: sub_5C52
; Address:  0x00005C52 - 0x00005C9C (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0x000042EA (sub_4272) [Code_Near_Call]
; Callees (1):
;   -> 0x0000617E (sub_617E) [Code_Near_Call]
; ============================================================================

sub_5C52:
  ; XREF IN: 0x000042EA(Code_Near_Call)
  00005C52  01206DF4          stm.l   er4-er6, @-sp
  00005C56  1B97              subs    #4, sp
  00005C58  7A0400FFE2B8      mov.l   #unk_FFE2B8, er4  ; XREF OUT: 0x00FFE2B8:unk_FFE2B8
  00005C5E  0FC0              mov.l   er4, er0
  00005C60  1A91              sub.l   er1, er1
  00005C62  F984              mov.b   #0x84, r1l
  00005C64  010069F1          mov.l   er1, @sp
  00005C68  F9FF              mov.b   #0xFF, r1l
  00005C6A  5E00617E          jsr     sub_617E:24  ; XREF OUT: 0x0000617E:sub_617E
  00005C6E  FE21              mov.b   #0x21, r6l ; '!'
  00005C70  1AD5              sub.l   er5, er5
loc_5C72:
  ; XREF IN: 0x00005C92(Code_Near_Jump)
  00005C72  0FD0              mov.l   er5, er0
  00005C74  1070              shll.l  #2, er0
  00005C76  010078006B210000  mov.l   @(0x62F8:32,er0), er1
  00005C80  0AC0              add.l   er4, er0
  00005C82  01006981          mov.l   er1, @er0
  00005C86  7A21FFFFFFFF      cmp.l   #0xFFFFFFFF, er1
  00005C8C  4706              beq     loc_5C94:8  ; XREF OUT: 0x00005C94:loc_5C94
  00005C8E  0B75              inc.l   #1, er5
  00005C90  1A0E              dec.b   r6l
  00005C92  46DE              bne     loc_5C72:8  ; XREF OUT: 0x00005C72:loc_5C72
loc_5C94:
  ; XREF IN: 0x00005C8C(Code_Near_Jump)
  00005C94  0B97              adds    #4, sp
  00005C96  01206D76          ldm.l   @sp+, er4-er6
  00005C9A  5470              rts
