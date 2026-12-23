; ============================================================================
; Function: sub_4D80
; Address:  0x00004D80 - 0x00004DC4 (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0x00004B10 (sub_4272) [Code_Near_Call]
; Callees (5):
;   -> 0x00005B6C (sub_5B6C) [Code_Near_Call]
;   -> 0x00004C4C (sub_4C4C) [Code_Near_Call]
;   -> 0x000054BE (sub_54BE) [Code_Near_Call]
;   -> 0x00004DC4 (sub_4DC4) [Code_Near_Call]
;   -> 0x00004E06 (sub_4E06) [Code_Near_Call]
; ============================================================================

sub_4D80:
  ; XREF IN: 0x00004B10(Code_Near_Call)
  00004D80  6A10E1D77360      btst    #6, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  00004D86  4608              bne     loc_4D90:8  ; XREF OUT: 0x00004D90:loc_4D90
  00004D88  6A08E2AA          mov.b   @0xFFFFE2AA:16, r0l  ; XREF OUT: 0xFFFFE2AA
  00004D8C  461C              bne     loc_4DAA:8  ; XREF OUT: 0x00004DAA:loc_4DAA
  00004D8E  5470              rts
loc_4D90:
  ; XREF IN: 0x00004D86(Code_Near_Jump)
  00004D90  6A18E1D77260      bclr    #6, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  00004D96  1888              sub.b   r0l, r0l
  00004D98  6A88E2AA          mov.b   r0l, @0xFFFFE2AA:16  ; XREF OUT: 0xFFFFE2AA
  00004D9C  5E005B6C          jsr     sub_5B6C:24  ; XREF OUT: 0x00005B6C:sub_5B6C
  00004DA0  5E004C4C          jsr     sub_4C4C:24  ; XREF OUT: 0x00004C4C:sub_4C4C
  00004DA4  F801              mov.b   #1, r0l
  00004DA6  6A88E2AA          mov.b   r0l, @0xFFFFE2AA:16  ; XREF OUT: 0xFFFFE2AA
loc_4DAA:
  ; XREF IN: 0x00004D8C(Code_Near_Jump)
  00004DAA  6A08E1D7          mov.b   @0xFFFFE1D7:16, r0l  ; XREF OUT: 0xFFFFE1D7
  00004DAE  4A12              bpl     locret_4DC2:8  ; XREF OUT: 0x00004DC2:locret_4DC2
  00004DB0  6A18E1D77270      bclr    #7, @0xFFFFE1D7:16  ; XREF OUT: 0xFFFFE1D7
  00004DB6  5E0054BE          jsr     sub_54BE:24  ; XREF OUT: 0x000054BE:sub_54BE
  00004DBA  0C88              mov.b   r0l, r0l
  00004DBC  4704              beq     locret_4DC2:8  ; XREF OUT: 0x00004DC2:locret_4DC2
  00004DBE  5504              bsr     sub_4DC4:8  ; XREF OUT: 0x00004DC4:sub_4DC4
  00004DC0  5544              bsr     sub_4E06:8  ; XREF OUT: 0x00004E06:sub_4E06
locret_4DC2:
  ; XREF IN: 0x00004DAE(Code_Near_Jump), 0x00004DBC(Code_Near_Jump)
  00004DC2  5470              rts
