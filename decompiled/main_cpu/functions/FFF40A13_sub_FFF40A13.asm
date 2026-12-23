; ============================================================================
; Function: sub_FFF40A13
; Address:  0xFFF40A13 - 0xFFF40A40 (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF407D2 (sub_FFF407D2) [Code_Near_Jump]
; ============================================================================

sub_FFF40A13:
  ; XREF IN: 0xFFF407D2(Code_Near_Jump)
  FFF40A13  FB42340A0000      mov.l   #byte_A34, r4  ; XREF OUT: 0x00000A34:byte_A34
  FFF40A19  594555            movu.b  55h[r4], r5
  FFF40A1C  6175              cmp     #7, r5
  FFF40A1E  1A                bne.s   loc_FFF40A28  ; XREF OUT: 0xFFF40A28:loc_FFF40A28
  FFF40A1F  594552            movu.b  52h[r4], r5
  FFF40A22  6105              cmp     #0, r5
  FFF40A24  200D              beq.b   loc_FFF40A31  ; XREF OUT: 0xFFF40A31:loc_FFF40A31
  FFF40A26  2E12              bra.b   loc_FFF40A38  ; XREF OUT: 0xFFF40A38:loc_FFF40A38
loc_FFF40A28:
  ; XREF IN: 0xFFF40A1E(Code_Near_Jump)
  FFF40A28  6185              cmp     #8, r5
  FFF40A2A  1A                bne.s   loc_FFF40A34  ; XREF OUT: 0xFFF40A34:loc_FFF40A34
  FFF40A2B  5945C5            movu.b  0C5h[r4], r5
  FFF40A2E  6105              cmp     #0, r5
  FFF40A30  10                beq.s   loc_FFF40A38  ; XREF OUT: 0xFFF40A38:loc_FFF40A38
loc_FFF40A31:
  ; XREF IN: 0xFFF40A24(Code_Near_Jump)
  FFF40A31  6601              mov.l   #0, r1
  FFF40A33  02                rts
loc_FFF40A34:
  ; XREF IN: 0xFFF40A2A(Code_Near_Jump)
  FFF40A34  5941C8            movu.b  0C8h[r4], r1
  FFF40A37  02                rts
loc_FFF40A38:
  ; XREF IN: 0xFFF40A26(Code_Near_Jump), 0xFFF40A30(Code_Near_Jump)
  FFF40A38  5941C8            movu.b  0C8h[r4], r1
  FFF40A3B  7E01              not     r1
  FFF40A3D  6411              and     #1, r1
  FFF40A3F  02                rts
