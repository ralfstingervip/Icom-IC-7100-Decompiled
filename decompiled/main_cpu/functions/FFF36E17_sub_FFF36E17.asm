; ============================================================================
; Function: sub_FFF36E17
; Address:  0xFFF36E17 - 0xFFF36E39 (size=34 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF071BB (sub_FFF070F8) [Code_Near_Call]
;   <- 0xFFF0B6E6 (sub_FFF0B6D1) [Code_Near_Call]
;   <- 0xFFF0BC6B (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF25D7A (sub_FFF25D6C) [Code_Near_Call]
;   <- 0xFFF43899 (sub_FFF43863) [Code_Near_Call]
; ============================================================================

sub_FFF36E17:
  ; XREF IN: 0xFFF071BB(Code_Near_Call), 0xFFF0B6E6(Code_Near_Call), 0xFFF0BC6B(Code_Near_Call), 0xFFF25D7A(Code_Near_Call), 0xFFF43899(Code_Near_Call)
  FFF36E17  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF36E1D  594534            movu.b  34h[r4], r5
  FFF36E20  6601              mov.l   #0, r1
  FFF36E22  6865              shlr    #6, r5
  FFF36E24  5B55              movu.b  r5, r5
  FFF36E26  6105              cmp     #0, r5
  FFF36E28  2010              beq.b   loc_FFF36E38  ; XREF OUT: 0xFFF36E38:loc_FFF36E38
  FFF36E2A  FB52CFB10000      mov.l   #byte_B1CF, r5  ; XREF OUT: 0x0000B1CF:byte_B1CF
  FFF36E30  F457              btst    #7, [r5].b
  FFF36E32  16                beq.s   loc_FFF36E38  ; XREF OUT: 0xFFF36E38:loc_FFF36E38
  FFF36E33  F456              btst    #6, [r5].b
  FFF36E35  13                beq.s   loc_FFF36E38  ; XREF OUT: 0xFFF36E38:loc_FFF36E38
  FFF36E36  6611              mov.l   #1, r1
loc_FFF36E38:
  ; XREF IN: 0xFFF36E28(Code_Near_Jump), 0xFFF36E32(Code_Near_Jump), 0xFFF36E35(Code_Near_Jump)
  FFF36E38  02                rts
