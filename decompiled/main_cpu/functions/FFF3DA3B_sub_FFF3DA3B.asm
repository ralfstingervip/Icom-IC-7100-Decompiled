; ============================================================================
; Function: sub_FFF3DA3B
; Address:  0xFFF3DA3B - 0xFFF3DA51 (size=22 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF08399 (sub_FFF08385) [Code_Near_Call]
;   <- 0xFFF083EB (sub_FFF083D1) [Code_Near_Call]
;   <- 0xFFF083FA (sub_FFF083D1) [Code_Near_Call]
;   <- 0xFFF3DBB4 (sub_FFF3DBB2) [Code_Near_Call]
; ============================================================================

sub_FFF3DA3B:
  ; XREF IN: 0xFFF08399(Code_Near_Call), 0xFFF083EB(Code_Near_Call), 0xFFF083FA(Code_Near_Call), 0xFFF3DBB4(Code_Near_Call)
  FFF3DA3B  FB42B2360000      mov.l   #byte_36B2, r4  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3DA41  B04D              movu.b  1[r4], r5
  FFF3DA43  6105              cmp     #0, r5
  FFF3DA45  19                bne.s   loc_FFF3DA4E  ; XREF OUT: 0xFFF3DA4E:loc_FFF3DA4E
  FFF3DA46  594531            movu.b  31h[r4], r5
  FFF3DA49  6601              mov.l   #0, r1
  FFF3DA4B  6105              cmp     #0, r5
  FFF3DA4D  13                beq.s   loc_FFF3DA50  ; XREF OUT: 0xFFF3DA50:loc_FFF3DA50
loc_FFF3DA4E:
  ; XREF IN: 0xFFF3DA45(Code_Near_Jump)
  FFF3DA4E  6611              mov.l   #1, r1
loc_FFF3DA50:
  ; XREF IN: 0xFFF3DA4D(Code_Near_Jump)
  FFF3DA50  02                rts
