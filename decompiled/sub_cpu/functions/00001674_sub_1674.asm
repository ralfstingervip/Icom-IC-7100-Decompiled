; ============================================================================
; Function: sub_1674
; Address:  0x00001674 - 0x000016CC (size=88 bytes, chunks=1)
; Callers (2):
;   <- 0x00001162 (Boot_Vec_000_Reset) [Code_Near_Call]
;   <- 0x00004B04 (sub_4AF0) [Code_Near_Call]
; Callees (4):
;   -> 0x00001638 (sub_1638) [Code_Near_Call]
;   -> 0x000012E4 (sub_12E4) [Code_Near_Call]
;   -> 0x00001452 (sub_1452) [Code_Near_Call]
;   -> 0x00001272 (sub_1272) [Code_Near_Call]
; ============================================================================

sub_1674:
  ; XREF IN: 0x00001162(Code_Near_Call), 0x00004B04(Code_Near_Call)
  00001674  7937000E          sub.w   #0xE, r7
  00001678  0480              orc     #0x80, ccr
  0000167A  55BC              bsr     sub_1638:8  ; XREF OUT: 0x00001638:sub_1638
  0000167C  1888              sub.b   r0l, r0l
  0000167E  6EF8000A          mov.b   r0l, @(0xE+var_4:16,sp)
  00001682  6EF8000C          mov.b   r0l, @(0xE+var_2:16,sp)
  00001686  0C89              mov.b   r0l, r1l
  00001688  1811              sub.b   r1h, r1h
loc_168A:
  ; XREF IN: 0x00001696(Code_Near_Jump)
  0000168A  1A80              sub.l   er0, er0
  0000168C  0C98              mov.b   r1l, r0l
  0000168E  0AF0              add.l   sp, er0
  00001690  6881              mov.b   r1h, @er0
  00001692  0A09              inc.b   r1l
  00001694  A909              cmp.b   #9, r1l
  00001696  45F2              bcs     loc_168A:8  ; XREF OUT: 0x0000168A:loc_168A
  00001698  7A0400FFE0FC      mov.l   #unk_FFE0FC, er4  ; XREF OUT: 0x00FFE0FC:unk_FFE0FC
loc_169E:
  ; XREF IN: 0x000016A6(Code_Near_Jump), 0x000016CA(Code_Near_Jump)
  0000169E  0FF0              mov.l   sp, er0
  000016A0  5E0012E4          jsr     sub_12E4:24  ; XREF OUT: 0x000012E4:sub_12E4
  000016A4  0C88              mov.b   r0l, r0l
  000016A6  46F6              bne     loc_169E:8  ; XREF OUT: 0x0000169E:loc_169E
  000016A8  0FF0              mov.l   sp, er0
  000016AA  7910000A          add.w   #0xA, r0
  000016AE  0FF1              mov.l   sp, er1
  000016B0  7911000C          add.w   #0xC, r1
  000016B4  5E001452          jsr     sub_1452:24  ; XREF OUT: 0x00001452:sub_1452
  000016B8  0C88              mov.b   r0l, r0l
  000016BA  460A              bne     loc_16C6:8  ; XREF OUT: 0x000016C6:loc_16C6
  000016BC  6E78000A          mov.b   @(0xE+var_4:16,sp), r0l
  000016C0  6E70000C          mov.b   @(0xE+var_2:16,sp), r0h
  000016C4  5D40              jsr     @er4
loc_16C6:
  ; XREF IN: 0x000016BA(Code_Near_Jump)
  000016C6  5E001272          jsr     sub_1272:24  ; XREF OUT: 0x00001272:sub_1272
  000016CA  40D2              bra     loc_169E:8  ; XREF OUT: 0x0000169E:loc_169E
