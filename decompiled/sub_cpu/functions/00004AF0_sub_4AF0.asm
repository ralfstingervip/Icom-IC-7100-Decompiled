; ============================================================================
; Function: sub_4AF0
; Address:  0x00004AF0 - 0x00004B0A (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0x00004B0A (sub_4272) [Code_Near_Call]
; Callees (2):
;   -> 0x0000455C (sub_455C) [Code_Near_Call]
;   -> 0x00001674 (sub_1674) [Code_Near_Call]
; ============================================================================

sub_4AF0:
  ; XREF IN: 0x00004B0A(Code_Near_Call)
  00004AF0  6A08E1D5          mov.b   @0xFFFFE1D5:16, r0l  ; XREF OUT: 0xFFFFE1D5
  00004AF4  4712              beq     locret_4B08:8  ; XREF OUT: 0x00004B08:locret_4B08
  00004AF6  1888              sub.b   r0l, r0l
  00004AF8  6A88E1D5          mov.b   r0l, @0xFFFFE1D5:16  ; XREF OUT: 0xFFFFE1D5
  00004AFC  5E00455C          jsr     sub_455C:24  ; XREF OUT: 0x0000455C:sub_455C
  00004B00  A803              cmp.b   #3, r0l
  00004B02  4604              bne     locret_4B08:8  ; XREF OUT: 0x00004B08:locret_4B08
  00004B04  5E001674          jsr     sub_1674:24  ; XREF OUT: 0x00001674:sub_1674
locret_4B08:
  ; XREF IN: 0x00004AF4(Code_Near_Jump), 0x00004B02(Code_Near_Jump)
  00004B08  5470              rts
