; ============================================================================
; Function: sub_4C4C
; Address:  0x00004C4C - 0x00004D80 (size=308 bytes, chunks=1)
; Callers (1):
;   <- 0x00004DA0 (sub_4D80) [Code_Near_Call]
; Callees (3):
;   -> 0x00004B2A (sub_4B2A) [Code_Near_Call]
;   -> 0x0000617E (sub_617E) [Code_Near_Call]
;   -> 0x00004BDC (sub_4BDC) [Code_Near_Call]
; ============================================================================

sub_4C4C:
  ; XREF IN: 0x00004DA0(Code_Near_Call)
  00004C4C  01106DF2          stm.l   er2-er3, @-sp
  00004C50  1B97              subs    #4, sp
  00004C52  7FE27020          bset    #2, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004C56  7FE27050          bset    #5, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004C5A  7FE27000          bset    #0, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004C5E  7FE57260          bclr    #6, @0xFFFFFFE5:8  ; XREF OUT: 0xFFFFFFE5
  00004C62  18BB              sub.b   r3l, r3l
loc_4C64:
  ; XREF IN: 0x00004C82(Code_Near_Jump)
  00004C64  F905              mov.b   #5, r1l
  00004C66  50B1              mulxu.b r3l, r1
  00004C68  1771              extu.l  er1
  00004C6A  7A1100006276      add.l   #0x6276, er1
  00004C70  0F92              mov.l   er1, er2
  00004C72  0B72              inc.l   #1, er2
  00004C74  6810              mov.b   @er1, r0h
  00004C76  0CB8              mov.b   r3l, r0l
  00004C78  0FA1              mov.l   er2, er1
  00004C7A  5E004B2A          jsr     sub_4B2A:24  ; XREF OUT: 0x00004B2A:sub_4B2A
  00004C7E  0A0B              inc.b   r3l
  00004C80  AB06              cmp.b   #6, r3l
  00004C82  45E0              bcs     loc_4C64:8  ; XREF OUT: 0x00004C64:loc_4C64
  00004C84  7FE27030          bset    #3, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00004C88  7A0000FFE2A0      mov.l   #unk_FFE2A0, er0  ; XREF OUT: 0x00FFE2A0:unk_FFE2A0
  00004C8E  1AB3              sub.l   er3, er3
  00004C90  FB04              mov.b   #4, r3l
  00004C92  010069F3          mov.l   er3, @sp
  00004C96  790100FF          mov.w   #0xFF, r1
  00004C9A  5E00617E          jsr     sub_617E:24  ; XREF OUT: 0x0000617E:sub_617E
  00004C9E  6A2100006281      mov.b   @byte_6281:32, r1h  ; XREF OUT: 0x00006281:byte_6281
  00004CA4  1899              sub.b   r1l, r1l
  00004CA6  6A2800006282      mov.b   @byte_6282:32, r0l  ; XREF OUT: 0x00006282:byte_6282
  00004CAC  1750              extu.w  r0
  00004CAE  0901              add.w   r0, r1
  00004CB0  6B81E28A          mov.w   r1, @0xFFFFE28A:16  ; XREF OUT: 0xFFFFE28A
  00004CB4  0D12              mov.w   r1, r2
  00004CB6  6B81E28C          mov.w   r1, @0xFFFFE28C:16  ; XREF OUT: 0xFFFFE28C
  00004CBA  18AA              sub.b   r2l, r2l
  00004CBC  6A8AE2AC          mov.b   r2l, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  00004CC0  6A8AE2AB          mov.b   r2l, @0xFFFFE2AB:16  ; XREF OUT: 0xFFFFE2AB
  00004CC4  6A8AE2AD          mov.b   r2l, @0xFFFFE2AD:16  ; XREF OUT: 0xFFFFE2AD
  00004CC8  6A10E2AC7700      bld     #0, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  00004CCE  7FE46700          bst     #0, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00004CD2  6A10E2AC7710      bld     #1, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  00004CD8  7FE46710          bst     #1, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00004CDC  6A10E2AC7720      bld     #2, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  00004CE2  7FE46720          bst     #2, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00004CE6  6A10E2AC7730      bld     #3, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  00004CEC  7FE46730          bst     #3, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00004CF0  6A10E2AC7740      bld     #4, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  00004CF6  7FE46740          bst     #4, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00004CFA  6A10E2AC7750      bld     #5, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  00004D00  7FE46750          bst     #5, @0xFFFFFFE4:8  ; XREF OUT: 0xFFFFFFE4
  00004D04  6A0AE2AC          mov.b   @0xFFFFE2AC:16, r2l  ; XREF OUT: 0xFFFFE2AC
  00004D08  6A8AE2AF          mov.b   r2l, @0xFFFFE2AF:16  ; XREF OUT: 0xFFFFE2AF
  00004D0C  6A10E2AB7700      bld     #0, @0xFFFFE2AB:16  ; XREF OUT: 0xFFFFE2AB
  00004D12  7FE16700          bst     #0, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00004D16  6A10E2AB7730      bld     #3, @0xFFFFE2AB:16  ; XREF OUT: 0xFFFFE2AB
  00004D1C  7FE16730          bst     #3, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00004D20  6A10E2AB7740      bld     #4, @0xFFFFE2AB:16  ; XREF OUT: 0xFFFFE2AB
  00004D26  7FE16740          bst     #4, @0xFFFFFFE1:8  ; XREF OUT: 0xFFFFFFE1
  00004D2A  6A0AE2AB          mov.b   @0xFFFFE2AB:16, r2l  ; XREF OUT: 0xFFFFE2AB
  00004D2E  6A8AE2AE          mov.b   r2l, @0xFFFFE2AE:16  ; XREF OUT: 0xFFFFE2AE
  00004D32  6A10E2AD7770      bld     #7, @0xFFFFE2AD:16  ; XREF OUT: 0xFFFFE2AD
  00004D38  7FE56770          bst     #7, @0xFFFFFFE5:8  ; XREF OUT: 0xFFFFFFE5
  00004D3C  6A0AE2AD          mov.b   @0xFFFFE2AD:16, r2l  ; XREF OUT: 0xFFFFE2AD
  00004D40  6A8AE2B0          mov.b   r2l, @0xFFFFE2B0:16  ; XREF OUT: 0xFFFFE2B0
  00004D44  18AA              sub.b   r2l, r2l
loc_4D46:
  ; XREF IN: 0x00004D5C(Code_Near_Jump)
  00004D46  1A80              sub.l   er0, er0
  00004D48  0CA8              mov.b   r2l, r0l
  00004D4A  1030              shll.l  er0
  00004D4C  78006B2000006266  mov.w   @(0x6266:32,er0), r0
  00004D54  5E004BDC          jsr     sub_4BDC:24  ; XREF OUT: 0x00004BDC:sub_4BDC
  00004D58  0A0A              inc.b   r2l
  00004D5A  AA08              cmp.b   #8, r2l
  00004D5C  45E8              bcs     loc_4D46:8  ; XREF OUT: 0x00004D46:loc_4D46
  00004D5E  79002040          mov.w   #0x2040, r0
  00004D62  6B80E2A8          mov.w   r0, @0xFFFFE2A8:16  ; XREF OUT: 0xFFFFE2A8
  00004D66  7A0000FFE2A4      mov.l   #unk_FFE2A4, er0  ; XREF OUT: 0x00FFE2A4:unk_FFE2A4
  00004D6C  010069F3          mov.l   er3, @sp
  00004D70  790100FF          mov.w   #0xFF, r1
  00004D74  5E00617E          jsr     sub_617E:24  ; XREF OUT: 0x0000617E:sub_617E
  00004D78  0B97              adds    #4, sp
  00004D7A  01106D73          ldm.l   @sp+, er2-er3
  00004D7E  5470              rts
