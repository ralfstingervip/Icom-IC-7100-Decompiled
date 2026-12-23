; ============================================================================
; Function: sub_FFF54F27
; Address:  0xFFF54F27 - 0xFFF54F43 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D85 (sub_FFF28C7C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4FF40 (sub_FFF4FF40) [Code_Near_Call]
;   -> 0xFFF54E64 (sub_FFF54E64) [Code_Near_Call]
;   -> 0xFFF54EA6 (sub_FFF54EA6) [Code_Near_Jump]
; ============================================================================

sub_FFF54F27:
  ; XREF IN: 0xFFF28D85(Code_Near_Call)
  FFF54F27  6631              mov.l   #3, r1
  FFF54F29  0517B0FF          bsr.a   sub_FFF4FF40  ; XREF OUT: 0xFFF4FF40:sub_FFF4FF40
  FFF54F2D  6101              cmp     #0, r1
  FFF54F2F  2013              beq.b   loc_FFF54F42  ; XREF OUT: 0xFFF54F42:loc_FFF54F42
  FFF54F31  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF54F37  5845              movu.b  [r4], r5
  FFF54F39  6105              cmp     #0, r5
  FFF54F3B  1F                bne.s   loc_FFF54F42  ; XREF OUT: 0xFFF54F42:loc_FFF54F42
  FFF54F3C  3928FF            bsr.w   sub_FFF54E64  ; XREF OUT: 0xFFF54E64:sub_FFF54E64
  FFF54F3F  3867FF            bra.w   sub_FFF54EA6  ; XREF OUT: 0xFFF54EA6:sub_FFF54EA6
loc_FFF54F42:
  ; XREF IN: 0xFFF54F2F(Code_Near_Jump), 0xFFF54F3B(Code_Near_Jump)
  FFF54F42  02                rts
