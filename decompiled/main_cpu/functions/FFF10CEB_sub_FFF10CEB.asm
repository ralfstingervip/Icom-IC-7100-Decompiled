; ============================================================================
; Function: sub_FFF10CEB
; Address:  0xFFF10CEB - 0xFFF10D0F (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF10ACC (sub_FFF107BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF05B29 (sub_FFF05B29) [Code_Near_Call]
; ============================================================================

sub_FFF10CEB:
  ; XREF IN: 0xFFF10ACC(Code_Near_Call)
  FFF10CEB  053E4EFF          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF10CEF  6101              cmp     #0, r1
  FFF10CF1  211D              bne.b   loc_FFF10D0E  ; XREF OUT: 0xFFF10D0E:loc_FFF10D0E
  FFF10CF3  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10CF9  FB42FDAA0000      mov.l   #byte_AAFD, r4  ; XREF OUT: 0x0000AAFD:byte_AAFD
  FFF10CFF  F457              btst    #7, [r5].b
  FFF10D01  16                beq.s   loc_FFF10D07  ; XREF OUT: 0xFFF10D07:loc_FFF10D07
  FFF10D02  5845              movu.b  [r4], r5
  FFF10D04  6215              add     #1, r5
  FFF10D06  0D                bra.s   loc_FFF10D0B  ; XREF OUT: 0xFFF10D0B:loc_FFF10D0B
loc_FFF10D07:
  ; XREF IN: 0xFFF10D01(Code_Near_Jump)
  FFF10D07  5845              movu.b  [r4], r5
  FFF10D09  6015              sub     #1, r5
loc_FFF10D0B:
  ; XREF IN: 0xFFF10D06(Code_Near_Jump)
  FFF10D0B  C345              mov.b   r5, [r4]
  FFF10D0D  02                rts
loc_FFF10D0E:
  ; XREF IN: 0xFFF10CF1(Code_Near_Jump)
  FFF10D0E  02                rts
