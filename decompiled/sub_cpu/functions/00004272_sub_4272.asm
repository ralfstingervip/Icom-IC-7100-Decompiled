; ============================================================================
; Function: sub_4272
; Address:  0x00004272 - 0x000042B6 (size=160 bytes, chunks=3)
; Callers (1):
;   <- 0x000063F8 (App_Vec_000_Reset) [Code_Near_Call]
; Callees (16):
;   -> 0x0000455C (sub_455C) [Code_Near_Call]
;   -> 0x0000171E (sub_171E) [Code_Near_Call]
;   -> 0x0000434E (sub_434E) [Code_Near_Call]
;   -> 0x00005BD6 (sub_5BD6) [Code_Near_Call]
;   -> 0x00005CC0 (sub_5CC0) [Code_Near_Call]
;   -> 0x00005C52 (sub_5C52) [Code_Near_Call]
;   -> 0x00005692 (sub_5692) [Code_Near_Call]
;   -> 0x000059CC (sub_59CC) [Code_Near_Call]
;   -> 0x00004AF0 (sub_4AF0) [Code_Near_Call]
;   -> 0x000048C0 (sub_48C0) [Code_Near_Call]
;   -> 0x00004D80 (sub_4D80) [Code_Near_Call]
;   -> 0x00005BE2 (sub_5BE2) [Code_Near_Call]
;   -> 0x00004A4C (sub_4A4C) [Code_Near_Call]
;   -> 0x000056B6 (sub_56B6) [Code_Near_Call]
;   -> 0x00005738 (sub_5738) [Code_Near_Call]
;   -> 0x00005B48 (sub_5B48) [Code_Near_Call]
; ============================================================================

; --- Chunk 0x00004272..0x000042B6 ---
sub_4272:
  ; XREF IN: 0x000063F8(Code_Near_Call)
  00004272  1888              sub.b   r0l, r0l
  00004274  6A88E1D5          mov.b   r0l, @0xFFFFE1D5:16  ; XREF OUT: 0xFFFFE1D5
loc_4278:
  ; XREF IN: 0x000042B2(Code_Near_Jump)
  00004278  F801              mov.b   #1, r0l
  0000427A  6A88E256          mov.b   r0l, @0xFFFFE256:16  ; XREF OUT: 0xFFFFE256
  0000427E  0480              orc     #0x80, ccr
  00004280  6A3800FF05247210  bclr    #1, @dword_FF0521+3:32  ; XREF OUT: 0x00FF0524
  00004288  6A3800FF05217010  bset    #1, @dword_FF0521:32  ; XREF OUT: 0x00FF0521:dword_FF0521
  00004290  067F              andc    #0x7F, ccr
  00004292  0180              sleep
  00004294  6A09E1D5          mov.b   @0xFFFFE1D5:16, r1l  ; XREF OUT: 0xFFFFE1D5
  00004298  4714              beq     loc_42AE:8  ; XREF OUT: 0x000042AE:loc_42AE
  0000429A  1888              sub.b   r0l, r0l
  0000429C  6A88E1D5          mov.b   r0l, @0xFFFFE1D5:16  ; XREF OUT: 0xFFFFE1D5
  000042A0  5E00455C          jsr     sub_455C:24  ; XREF OUT: 0x0000455C:sub_455C
  000042A4  A802              cmp.b   #2, r0l
  000042A6  4606              bne     loc_42AE:8  ; XREF OUT: 0x000042AE:loc_42AE
  000042A8  1888              sub.b   r0l, r0l
  000042AA  6A88E256          mov.b   r0l, @0xFFFFE256:16  ; XREF OUT: 0xFFFFE256
loc_42AE:
  ; XREF IN: 0x00004298(Code_Near_Jump), 0x000042A6(Code_Near_Jump)
  000042AE  6A08E256          mov.b   @0xFFFFE256:16, r0l  ; XREF OUT: 0xFFFFE256
  000042B2  46C4              bne     loc_4278:8  ; XREF OUT: 0x00004278:loc_4278
  000042B4  401E              bra     loc_42D4:8  ; XREF OUT: 0x000042D4:loc_42D4
; --- Chunk 0x000042D4..0x00004310 ---
loc_42D4:
  ; XREF IN: 0x000042B4(Code_Near_Jump)
  000042D4  5E00171E          jsr     sub_171E:24  ; XREF OUT: 0x0000171E:sub_171E
  000042D8  5E00434E          jsr     sub_434E:24  ; XREF OUT: 0x0000434E:sub_434E
  000042DC  1888              sub.b   r0l, r0l
  000042DE  6A88E2AA          mov.b   r0l, @0xFFFFE2AA:16  ; XREF OUT: 0xFFFFE2AA
  000042E2  5E005BD6          jsr     sub_5BD6:24  ; XREF OUT: 0x00005BD6:sub_5BD6
  000042E6  5E005CC0          jsr     sub_5CC0:24  ; XREF OUT: 0x00005CC0:sub_5CC0
  000042EA  5E005C52          jsr     sub_5C52:24  ; XREF OUT: 0x00005C52:sub_5C52
  000042EE  6A08E1D6          mov.b   @0xFFFFE1D6:16, r0l  ; XREF OUT: 0xFFFFE1D6
  000042F2  E81F              and.b   #0x1F, r0l
  000042F4  7048              bset    #4, r0l
  000042F6  6A88E1D6          mov.b   r0l, @0xFFFFE1D6:16  ; XREF OUT: 0xFFFFE1D6
  000042FA  6A08E1D8          mov.b   @0xFFFFE1D8:16, r0l  ; XREF OUT: 0xFFFFE1D8
  000042FE  C8F0              or.b    #0xF0, r0l
  00004300  6A88E1D8          mov.b   r0l, @0xFFFFE1D8:16  ; XREF OUT: 0xFFFFE1D8
  00004304  5E005692          jsr     sub_5692:24  ; XREF OUT: 0x00005692:sub_5692
  00004308  5E0059CC          jsr     sub_59CC:24  ; XREF OUT: 0x000059CC:sub_59CC
  0000430C  5A004B0A          jmp     loc_4B0A:24  ; XREF OUT: 0x00004B0A:loc_4B0A
; --- Chunk 0x00004B0A..0x00004B2A ---
loc_4B0A:
  ; XREF IN: 0x0000430C(Code_Near_Jump), 0x00004B28(Code_Near_Jump)
  00004B0A  55E4              bsr     sub_4AF0:8  ; XREF OUT: 0x00004AF0:sub_4AF0
  00004B0C  5E0048C0          jsr     sub_48C0:24  ; XREF OUT: 0x000048C0:sub_48C0
  00004B10  5E004D80          jsr     sub_4D80:24  ; XREF OUT: 0x00004D80:sub_4D80
  00004B14  5E005BE2          jsr     sub_5BE2:24  ; XREF OUT: 0x00005BE2:sub_5BE2
  00004B18  5E004A4C          jsr     sub_4A4C:24  ; XREF OUT: 0x00004A4C:sub_4A4C
  00004B1C  5E0056B6          jsr     sub_56B6:24  ; XREF OUT: 0x000056B6:sub_56B6
  00004B20  5E005738          jsr     sub_5738:24  ; XREF OUT: 0x00005738:sub_5738
  00004B24  5E005B48          jsr     sub_5B48:24  ; XREF OUT: 0x00005B48:sub_5B48
  00004B28  40E0              bra     loc_4B0A:8  ; XREF OUT: 0x00004B0A:loc_4B0A
