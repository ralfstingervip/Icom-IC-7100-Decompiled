; ============================================================================
; Function: sub_4BFC
; Address:  0x00004BFC - 0x00004C4C (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0x00005158 (sub_4E06) [Code_Near_Call]
; Callees (1):
;   -> 0x00004462 (sub_4462) [Code_Near_Call]
; ============================================================================

sub_4BFC:
  ; XREF IN: 0x00005158(Code_Near_Call)
  00004BFC  01006B2000FFE0FE  mov.l   @dword_FFE0FE:32, er0  ; XREF OUT: 0x00FFE0FE:dword_FFE0FE
  00004C04  7A2000000009      cmp.l   #9, er0
  00004C0A  4614              bne     loc_4C20:8  ; XREF OUT: 0x00004C20:loc_4C20
  00004C0C  01006B00E12C      mov.l   @0xFFFFE12C:16, er0  ; XREF OUT: 0xFFFFE12C
  00004C12  7A10009C5388      add.l   #0x9C5388, er0
  00004C18  5E004462          jsr     sub_4462:24  ; XREF OUT: 0x00004462:sub_4462
  00004C1C  0C89              mov.b   r0l, r1l
  00004C1E  4004              bra     loc_4C24:8  ; XREF OUT: 0x00004C24:loc_4C24
loc_4C20:
  ; XREF IN: 0x00004C0A(Code_Near_Jump)
  00004C20  6A09E1D9          mov.b   @0xFFFFE1D9:16, r1l  ; XREF OUT: 0xFFFFE1D9
loc_4C24:
  ; XREF IN: 0x00004C1E(Code_Near_Jump)
  00004C24  1A80              sub.l   er0, er0
  00004C26  0C98              mov.b   r1l, r0l
  00004C28  1070              shll.l  #2, er0
  00004C2A  1030              shll.l  er0
  00004C2C  7A10000061EC      add.l   #0x61EC, er0
  00004C32  6E090005          mov.b   @(5:16,er0), r1l
  00004C36  6A89E2AC          mov.b   r1l, @0xFFFFE2AC:16  ; XREF OUT: 0xFFFFE2AC
  00004C3A  6E090004          mov.b   @(4:16,er0), r1l
  00004C3E  6A89E2AB          mov.b   r1l, @0xFFFFE2AB:16  ; XREF OUT: 0xFFFFE2AB
  00004C42  6E090006          mov.b   @(6:16,er0), r1l
  00004C46  6A89E2AD          mov.b   r1l, @0xFFFFE2AD:16  ; XREF OUT: 0xFFFFE2AD
  00004C4A  5470              rts
