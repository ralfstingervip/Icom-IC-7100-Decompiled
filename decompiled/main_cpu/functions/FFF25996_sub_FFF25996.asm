; ============================================================================
; Function: sub_FFF25996
; Address:  0xFFF25996 - 0xFFF259BC (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2662E (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF05B29 (sub_FFF05B29) [Code_Near_Call]
; ============================================================================

sub_FFF25996:
  ; XREF IN: 0xFFF2662E(Code_Near_Call)
  FFF25996  7EA6              push.l  r6
  FFF25998  059101FE          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF2599C  6606              mov.l   #0, r6
  FFF2599E  6101              cmp     #0, r1
  FFF259A0  200D              beq.b   loc_FFF259AD  ; XREF OUT: 0xFFF259AD:loc_FFF259AD
  FFF259A2  FB521BA80000      mov.l   #byte_A81B, r5  ; XREF OUT: 0x0000A81B:byte_A81B
  FFF259A8  F457              btst    #7, [r5].b
  FFF259AA  13                beq.s   loc_FFF259AD  ; XREF OUT: 0xFFF259AD:loc_FFF259AD
  FFF259AB  6616              mov.l   #1, r6
loc_FFF259AD:
  ; XREF IN: 0xFFF259A0(Code_Near_Jump), 0xFFF259AA(Code_Near_Jump)
  FFF259AD  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF259B3  7C06              btst    #0, r6
  FFF259B5  FCFD5229          bmgeu   #7, 29h[r5].b
  FFF259B9  3F6601            rtsd    #4, r6-r6
