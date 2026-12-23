; ============================================================================
; Function: sub_FFF10D0F
; Address:  0xFFF10D0F - 0xFFF10D33 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF10AD0 (sub_FFF107BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF05B29 (sub_FFF05B29) [Code_Near_Call]
; ============================================================================

sub_FFF10D0F:
  ; XREF IN: 0xFFF10AD0(Code_Near_Call)
  FFF10D0F  051A4EFF          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF10D13  6101              cmp     #0, r1
  FFF10D15  211D              bne.b   loc_FFF10D32  ; XREF OUT: 0xFFF10D32:loc_FFF10D32
  FFF10D17  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10D1D  FB42FFAA0000      mov.l   #byte_AAFF, r4  ; XREF OUT: 0x0000AAFF:byte_AAFF
  FFF10D23  F457              btst    #7, [r5].b
  FFF10D25  16                beq.s   loc_FFF10D2B  ; XREF OUT: 0xFFF10D2B:loc_FFF10D2B
  FFF10D26  5845              movu.b  [r4], r5
  FFF10D28  6215              add     #1, r5
  FFF10D2A  0D                bra.s   loc_FFF10D2F  ; XREF OUT: 0xFFF10D2F:loc_FFF10D2F
loc_FFF10D2B:
  ; XREF IN: 0xFFF10D25(Code_Near_Jump)
  FFF10D2B  5845              movu.b  [r4], r5
  FFF10D2D  6015              sub     #1, r5
loc_FFF10D2F:
  ; XREF IN: 0xFFF10D2A(Code_Near_Jump)
  FFF10D2F  C345              mov.b   r5, [r4]
  FFF10D31  02                rts
loc_FFF10D32:
  ; XREF IN: 0xFFF10D15(Code_Near_Jump)
  FFF10D32  02                rts
