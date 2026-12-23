; ============================================================================
; Function: sub_179E
; Address:  0x0000179E - 0x000017EC (size=78 bytes, chunks=1)
; Callees (4):
;   -> 0x00FFE0DA (unknown) [Code_Near_Call]
;   -> 0x00FFE0B4 (unknown) [Code_Near_Call]
;   -> 0x00001770 (sub_1770) [Code_Near_Call]
;   -> 0x00FFE0D2 (unknown) [Code_Near_Call]
; ============================================================================

sub_179E:
  0000179E  01106DF2          stm.l   er2-er3, @-sp
  000017A2  0F82              mov.l   er0, er2
  000017A4  FB01              mov.b   #1, r3l
  000017A6  7A2000000003      cmp.l   #3, er0
  000017AC  4236              bhi     loc_17E4:8  ; XREF OUT: 0x000017E4:loc_17E4
  000017AE  5EFFE0DA          jsr     unk_FFE0DA:24  ; XREF OUT: 0x00FFE0DA:unk_FFE0DA
  000017B2  0FA0              mov.l   er2, er0
  000017B4  1070              shll.l  #2, er0
  000017B6  0AA0              add.l   er2, er0
  000017B8  1030              shll.l  er0
  000017BA  010078006B2000FF  mov.l   @(dword_FFE5FC:32,er0), er0  ; XREF OUT: 0x00FFE5FC:dword_FFE5FC
  000017C4  0F82              mov.l   er0, er2
  000017C6  5EFFE0B4          jsr     unk_FFE0B4:24  ; XREF OUT: 0x00FFE0B4:unk_FFE0B4
loc_17CA:
  ; XREF IN: 0x000017D2(Code_Near_Jump)
  000017CA  6A2900FF0663      mov.b   @byte_FF0663:32, r1l  ; XREF OUT: 0x00FF0663:byte_FF0663
  000017D0  7709              bld     #0, r1l
  000017D2  44F6              bcc     loc_17CA:8  ; XREF OUT: 0x000017CA:loc_17CA
  000017D4  559A              bsr     sub_1770:8  ; XREF OUT: 0x00001770:sub_1770
  000017D6  0C88              mov.b   r0l, r0l
  000017D8  4708              beq     loc_17E2:8  ; XREF OUT: 0x000017E2:loc_17E2
  000017DA  0FA0              mov.l   er2, er0
  000017DC  5EFFE0D2          jsr     unk_FFE0D2:24  ; XREF OUT: 0x00FFE0D2:unk_FFE0D2
  000017E0  4002              bra     loc_17E4:8  ; XREF OUT: 0x000017E4:loc_17E4
loc_17E2:
  ; XREF IN: 0x000017D8(Code_Near_Jump)
  000017E2  18BB              sub.b   r3l, r3l
loc_17E4:
  ; XREF IN: 0x000017AC(Code_Near_Jump), 0x000017E0(Code_Near_Jump)
  000017E4  0CB8              mov.b   r3l, r0l
  000017E6  01106D73          ldm.l   @sp+, er2-er3
  000017EA  5470              rts
