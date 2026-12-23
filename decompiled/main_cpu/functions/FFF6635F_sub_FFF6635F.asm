; ============================================================================
; Function: sub_FFF6635F
; Address:  0xFFF6635F - 0xFFF6637D (size=30 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF675F6 (sub_FFF67535) [Code_Near_Call]
;   <- 0xFFF68592 (sub_FFF68590) [Code_Near_Call]
; ============================================================================

sub_FFF6635F:
  ; XREF IN: 0xFFF675F6(Code_Near_Call), 0xFFF68592(Code_Near_Call)
  FFF6635F  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF66365  5A453001          movu.b  130h[r4], r5
  FFF66369  6115              cmp     #1, r5
  FFF6636B  200F              beq.b   loc_FFF6637A  ; XREF OUT: 0xFFF6637A:loc_FFF6637A
  FFF6636D  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF66373  5845              movu.b  [r4], r5
  FFF66375  6601              mov.l   #0, r1
  FFF66377  6115              cmp     #1, r5
  FFF66379  1B                bne.s   loc_FFF6637C  ; XREF OUT: 0xFFF6637C:loc_FFF6637C
loc_FFF6637A:
  ; XREF IN: 0xFFF6636B(Code_Near_Jump)
  FFF6637A  6611              mov.l   #1, r1
loc_FFF6637C:
  ; XREF IN: 0xFFF66379(Code_Near_Jump)
  FFF6637C  02                rts
