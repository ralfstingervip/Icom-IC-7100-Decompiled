; ============================================================================
; Function: Boot_Vec_000_Reset
; Address:  0x000010D2 - 0x00001176 (size=164 bytes, chunks=1)
; Callers (1):
;   <- 0x00000000 (non-func) [Code_Near_Jump]
; Callees (3):
;   -> 0x00001176 (sub_1176) [Code_Near_Call]
;   -> 0x0000171E (sub_171E) [Code_Near_Call]
;   -> 0x00001674 (sub_1674) [Code_Near_Call]
; ============================================================================

Boot_Vec_000_Reset:
  ; XREF IN: 0x00000000(Code_Near_Jump), 0x00000000(Data_Offset)
  000010D2  7A0700FFFF80      mov.l   #unk_FFFF80, sp  ; XREF OUT: 0x00FFFF80:unk_FFFF80
  000010D8  7FDC7270          bclr    #7, @0xFFFFFFDC:8  ; XREF OUT: 0xFFFFFFDC
  000010DC  F897              mov.b   #0x97, r0l
  000010DE  389A              mov.b   r0l, @0xFFFFFF9A:8  ; XREF OUT: 0xFFFFFF9A
  000010E0  F8A3              mov.b   #0xA3, r0l
  000010E2  389A              mov.b   r0l, @0xFFFFFF9A:8  ; XREF OUT: 0xFFFFFF9A
  000010E4  F8F7              mov.b   #0xF7, r0l
  000010E6  3899              mov.b   r0l, @0xFFFFFF99:8  ; XREF OUT: 0xFFFFFF99
  000010E8  F8F8              mov.b   #0xF8, r0l
  000010EA  3899              mov.b   r0l, @0xFFFFFF99:8  ; XREF OUT: 0xFFFFFF99
  000010EC  F887              mov.b   #0x87, r0l
  000010EE  389A              mov.b   r0l, @0xFFFFFF9A:8  ; XREF OUT: 0xFFFFFF9A
  000010F0  7FDC7070          bset    #7, @0xFFFFFFDC:8  ; XREF OUT: 0xFFFFFFDC
  000010F4  F80F              mov.b   #0xF, r0l
  000010F6  6AA800FF06D5      mov.b   r0l, @byte_FF06D5:32  ; XREF OUT: 0x00FF06D5:byte_FF06D5
  000010FC  F803              mov.b   #3, r0l
  000010FE  6AA800FF000C      mov.b   r0l, @byte_FF000C:32  ; XREF OUT: 0x00FF000C:byte_FF000C
  00001104  7A0100FF06D0      mov.l   #byte_FF06D0, er1  ; XREF OUT: 0x00FF06D0:byte_FF06D0
  0000110A  6818              mov.b   @er1, r0l  ; XREF OUT: 0x00FF06D0:byte_FF06D0
  0000110C  7278              bclr    #7, r0l
  0000110E  7068              bset    #6, r0l
  00001110  6898              mov.b   r0l, @er1  ; XREF OUT: 0x00FF06D0:byte_FF06D0
  00001112  F860              mov.b   #0x60, r0l ; '`'
  00001114  6898              mov.b   r0l, @er1  ; XREF OUT: 0x00FF06D0:byte_FF06D0
  00001116  6818              mov.b   @er1, r0l  ; XREF OUT: 0x00FF06D0:byte_FF06D0
  00001118  E83F              and.b   #0x3F, r0l
  0000111A  6898              mov.b   r0l, @er1  ; XREF OUT: 0x00FF06D0:byte_FF06D0
  0000111C  F9D1              mov.b   #0xD1, r1l
  0000111E  6818              mov.b   @er1, r0l
  00001120  7278              bclr    #7, r0l
  00001122  7068              bset    #6, r0l
  00001124  6898              mov.b   r0l, @er1
  00001126  F865              mov.b   #0x65, r0l ; 'e'
  00001128  6898              mov.b   r0l, @er1
  0000112A  6818              mov.b   @er1, r0l
  0000112C  E83F              and.b   #0x3F, r0l
  0000112E  6898              mov.b   r0l, @er1
  00001130  F9D2              mov.b   #0xD2, r1l
  00001132  6818              mov.b   @er1, r0l
  00001134  7278              bclr    #7, r0l
  00001136  7068              bset    #6, r0l
  00001138  6898              mov.b   r0l, @er1
  0000113A  F840              mov.b   #0x40, r0l ; '@'
  0000113C  6898              mov.b   r0l, @er1
  0000113E  6818              mov.b   @er1, r0l
  00001140  E83F              and.b   #0x3F, r0l
  00001142  6898              mov.b   r0l, @er1
  00001144  F9D3              mov.b   #0xD3, r1l
  00001146  6818              mov.b   @er1, r0l
  00001148  7278              bclr    #7, r0l
  0000114A  7068              bset    #6, r0l
  0000114C  6898              mov.b   r0l, @er1
  0000114E  F840              mov.b   #0x40, r0l ; '@'
  00001150  6898              mov.b   r0l, @er1
  00001152  6818              mov.b   @er1, r0l
  00001154  E83F              and.b   #0x3F, r0l
  00001156  6898              mov.b   r0l, @er1
  00001158  551C              bsr     sub_1176:8  ; XREF OUT: 0x00001176:sub_1176
  0000115A  0C88              mov.b   r0l, r0l
  0000115C  4708              beq     loc_1166:8  ; XREF OUT: 0x00001166:loc_1166
  0000115E  5E00171E          jsr     sub_171E:24  ; XREF OUT: 0x0000171E:sub_171E
  00001162  5E001674          jsr     sub_1674:24  ; XREF OUT: 0x00001674:sub_1674
loc_1166:
  ; XREF IN: 0x0000115C(Code_Near_Jump)
  00001166  01006B2000017FFC  mov.l   @App_VectorTable_Ptr:32, er0  ; XREF OUT: 0x00017FFC:App_VectorTable_Ptr
  0000116E  01006901          mov.l   @er0, er1
  00001172  5D10              jsr     @er1
  00001174  5470              rts
