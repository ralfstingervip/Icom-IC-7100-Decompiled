; ============================================================================
; Function: sub_FFF37E5A
; Address:  0xFFF37E5A - 0xFFF37E87 (size=45 bytes, chunks=1)
; ============================================================================

sub_FFF37E5A:
  ; XREF IN: 0xFFF80208(Data_Offset)
  FFF37E5A  5B11              movu.b  r1, r1
  FFF37E5C  6604              mov.l   #0, r4
  FFF37E5E  6101              cmp     #0, r1
  FFF37E60  2024              beq.b   loc_FFF37E84  ; XREF OUT: 0xFFF37E84:loc_FFF37E84
  FFF37E62  6111              cmp     #1, r1
  FFF37E64  17                beq.s   loc_FFF37E6B  ; XREF OUT: 0xFFF37E6B:loc_FFF37E6B
  FFF37E65  6121              cmp     #2, r1
  FFF37E67  2011              beq.b   loc_FFF37E78  ; XREF OUT: 0xFFF37E78:loc_FFF37E78
  FFF37E69  2E19              bra.b   loc_FFF37E82  ; XREF OUT: 0xFFF37E82:loc_FFF37E82
loc_FFF37E6B:
  ; XREF IN: 0xFFF37E64(Code_Near_Jump)
  FFF37E6B  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37E71  F5578C            btst    #7, 8Ch[r5].b
  FFF37E74  210E              bne.b   loc_FFF37E82  ; XREF OUT: 0xFFF37E82:loc_FFF37E82
  FFF37E76  2E0E              bra.b   loc_FFF37E84  ; XREF OUT: 0xFFF37E84:loc_FFF37E84
loc_FFF37E78:
  ; XREF IN: 0xFFF37E67(Code_Near_Jump)
  FFF37E78  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37E7E  F5578C            btst    #7, 8Ch[r5].b
  FFF37E81  1B                bne.s   loc_FFF37E84  ; XREF OUT: 0xFFF37E84:loc_FFF37E84
loc_FFF37E82:
  ; XREF IN: 0xFFF37E69(Code_Near_Jump), 0xFFF37E74(Code_Near_Jump)
  FFF37E82  6614              mov.l   #1, r4
loc_FFF37E84:
  ; XREF IN: 0xFFF37E60(Code_Near_Jump), 0xFFF37E76(Code_Near_Jump), 0xFFF37E81(Code_Near_Jump)
  FFF37E84  EF41              mov.l   r4, r1
  FFF37E86  02                rts
