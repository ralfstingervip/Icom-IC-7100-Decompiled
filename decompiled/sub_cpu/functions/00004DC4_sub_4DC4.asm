; ============================================================================
; Function: sub_4DC4
; Address:  0x00004DC4 - 0x00004E06 (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0x00004DBE (sub_4D80) [Code_Near_Call]
; Callees (1):
;   -> 0x00004E36 (sub_4E06) [Code_Near_Jump]
; ============================================================================

sub_4DC4:
  ; XREF IN: 0x00004DBE(Code_Near_Call)
  00004DC4  01006B01E130      mov.l   @0xFFFFE130:16, er1  ; XREF OUT: 0xFFFFE130
  00004DCA  01006B81E28E      mov.l   er1, @0xFFFFE28E:16  ; XREF OUT: 0xFFFFE28E
  00004DD0  6A09E134          mov.b   @0xFFFFE134:16, r1l  ; XREF OUT: 0xFFFFE134
  00004DD4  6A89E292          mov.b   r1l, @0xFFFFE292:16  ; XREF OUT: 0xFFFFE292
  00004DD8  6A08E1D6          mov.b   @0xFFFFE1D6:16, r0l  ; XREF OUT: 0xFFFFE1D6
  00004DDC  E8C0              and.b   #0xC0, r0l
  00004DDE  4708              beq     loc_4DE8:8  ; XREF OUT: 0x00004DE8:loc_4DE8
  00004DE0  6A18E29E7260      bclr    #6, @0xFFFFE29E:16  ; XREF OUT: 0xFFFFE29E
  00004DE6  400C              bra     loc_4DF4:8  ; XREF OUT: 0x00004DF4:loc_4DF4
loc_4DE8:
  ; XREF IN: 0x00004DDE(Code_Near_Jump)
  00004DE8  6A10E13A7700      bld     #0, @0xFFFFE13A:16  ; XREF OUT: 0xFFFFE13A
  00004DEE  6A18E29E6760      bst     #6, @0xFFFFE29E:16  ; XREF OUT: 0xFFFFE29E
loc_4DF4:
  ; XREF IN: 0x00004DE6(Code_Near_Jump)
  00004DF4  6B00E13C          mov.w   @0xFFFFE13C:16, r0  ; XREF OUT: 0xFFFFE13C
  00004DF8  6B80E294          mov.w   r0, @0xFFFFE294:16  ; XREF OUT: 0xFFFFE294
  00004DFC  6A08E136          mov.b   @0xFFFFE136:16, r0l  ; XREF OUT: 0xFFFFE136
  00004E00  6A88E296          mov.b   r0l, @0xFFFFE296:16  ; XREF OUT: 0xFFFFE296
  00004E04  4030              bra     loc_4E36:8  ; XREF OUT: 0x00004E36:loc_4E36
