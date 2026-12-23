; ============================================================================
; Function: sub_FFF054C2
; Address:  0xFFF054C2 - 0xFFF054E1 (size=31 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF054F7 (sub_FFF054E1) [Code_Near_Call]
;   <- 0xFFF0550C (sub_FFF054E1) [Code_Near_Call]
;   <- 0xFFF056B3 (sub_FFF056B3) [Code_Near_Call]
;   <- 0xFFF05730 (sub_FFF056C2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3F4A2 (sub_FFF3F4A2) [Code_Near_Call]
; ============================================================================

sub_FFF054C2:
  ; XREF IN: 0xFFF054F7(Code_Near_Call), 0xFFF0550C(Code_Near_Call), 0xFFF056B3(Code_Near_Call), 0xFFF05730(Code_Near_Call)
  FFF054C2  05E09F03          bsr.a   sub_FFF3F4A2  ; XREF OUT: 0xFFF3F4A2:sub_FFF3F4A2
  FFF054C6  755111            cmp     #11h, r1
  FFF054C9  2B15              ble.b   loc_FFF054DE  ; XREF OUT: 0xFFF054DE:loc_FFF054DE
  FFF054CB  755116            cmp     #16h, r1
  FFF054CE  2A05              bgt.b   loc_FFF054D3  ; XREF OUT: 0xFFF054D3:loc_FFF054D3
  FFF054D0  6611              mov.l   #1, r1
  FFF054D2  02                rts
loc_FFF054D3:
  ; XREF IN: 0xFFF054CE(Code_Near_Jump)
  FFF054D3  75511B            cmp     #1Bh, r1
  FFF054D6  2A05              bgt.b   loc_FFF054DB  ; XREF OUT: 0xFFF054DB:loc_FFF054DB
  FFF054D8  6621              mov.l   #2, r1
  FFF054DA  02                rts
loc_FFF054DB:
  ; XREF IN: 0xFFF054D6(Code_Near_Jump)
  FFF054DB  6631              mov.l   #3, r1
  FFF054DD  02                rts
loc_FFF054DE:
  ; XREF IN: 0xFFF054C9(Code_Near_Jump)
  FFF054DE  6601              mov.l   #0, r1
  FFF054E0  02                rts
