; ============================================================================
; Function: sub_FFF0A053
; Address:  0xFFF0A053 - 0xFFF0A067 (size=20 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0A069 (sub_FFF0A067) [Code_Near_Call]
;   <- 0xFFF17924 (sub_FFF17882) [Code_Near_Call]
;   <- 0xFFF1E184 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF41B38 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF4338B (sub_FFF43325) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4341F (sub_FFF4341F) [Code_Near_Call]
; ============================================================================

sub_FFF0A053:
  ; XREF IN: 0xFFF0A069(Code_Near_Call), 0xFFF17924(Code_Near_Call), 0xFFF1E184(Code_Near_Call), 0xFFF41B38(Code_Near_Call), 0xFFF4338B(Code_Near_Call)
  FFF0A053  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0A059  6601              mov.l   #0, r1
  FFF0A05B  F450              btst    #0, [r5].b
  FFF0A05D  11                beq.s   loc_FFF0A066  ; XREF OUT: 0xFFF0A066:loc_FFF0A066
  FFF0A05E  F058              bclr    #0, [r5].b
  FFF0A060  05BF9303          bsr.a   sub_FFF4341F  ; XREF OUT: 0xFFF4341F:sub_FFF4341F
  FFF0A064  6611              mov.l   #1, r1
loc_FFF0A066:
  ; XREF IN: 0xFFF0A05D(Code_Near_Jump)
  FFF0A066  02                rts
