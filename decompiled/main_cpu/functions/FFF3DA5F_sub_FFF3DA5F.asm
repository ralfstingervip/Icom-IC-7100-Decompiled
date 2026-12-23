; ============================================================================
; Function: sub_FFF3DA5F
; Address:  0xFFF3DA5F - 0xFFF3DA9B (size=60 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF1CE80 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF21097 (sub_FFF21097) [Code_Near_Call]
;   <- 0xFFF210C3 (sub_FFF210C1) [Code_Near_Call]
;   <- 0xFFF3D531 (sub_FFF3D4AC) [Code_Near_Call]
;   <- 0xFFF3D615 (sub_FFF3D613) [Code_Near_Call]
;   <- 0xFFF3DBD7 (sub_FFF3DBD5) [Code_Near_Call]
; ============================================================================

sub_FFF3DA5F:
  ; XREF IN: 0xFFF1CE80(Code_Near_Call), 0xFFF21097(Code_Near_Call), 0xFFF210C3(Code_Near_Call), 0xFFF3D531(Code_Near_Call), 0xFFF3D615(Code_Near_Call), 0xFFF3DBD7(Code_Near_Call)
  FFF3DA5F  FB42B2360000      mov.l   #byte_36B2, r4  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3DA65  5845              movu.b  [r4], r5
  FFF3DA67  6105              cmp     #0, r5
  FFF3DA69  212F              bne.b   loc_FFF3DA98  ; XREF OUT: 0xFFF3DA98:loc_FFF3DA98
  FFF3DA6B  B04D              movu.b  1[r4], r5
  FFF3DA6D  6105              cmp     #0, r5
  FFF3DA6F  2129              bne.b   loc_FFF3DA98  ; XREF OUT: 0xFFF3DA98:loc_FFF3DA98
  FFF3DA71  B0C5              movu.b  2[r4], r5
  FFF3DA73  6105              cmp     #0, r5
  FFF3DA75  2123              bne.b   loc_FFF3DA98  ; XREF OUT: 0xFFF3DA98:loc_FFF3DA98
  FFF3DA77  594531            movu.b  31h[r4], r5
  FFF3DA7A  6105              cmp     #0, r5
  FFF3DA7C  211C              bne.b   loc_FFF3DA98  ; XREF OUT: 0xFFF3DA98:loc_FFF3DA98
  FFF3DA7E  59452A            movu.b  2Ah[r4], r5
  FFF3DA81  6105              cmp     #0, r5
  FFF3DA83  2115              bne.b   loc_FFF3DA98  ; XREF OUT: 0xFFF3DA98:loc_FFF3DA98
  FFF3DA85  59452C            movu.b  2Ch[r4], r5
  FFF3DA88  6105              cmp     #0, r5
  FFF3DA8A  210E              bne.b   loc_FFF3DA98  ; XREF OUT: 0xFFF3DA98:loc_FFF3DA98
  FFF3DA8C  FB522C040000      mov.l   #byte_42C, r5  ; XREF OUT: 0x0000042C:byte_42C
  FFF3DA92  6601              mov.l   #0, r1
  FFF3DA94  F55002            btst    #0, 2[r5].b
  FFF3DA97  13                beq.s   loc_FFF3DA9A  ; XREF OUT: 0xFFF3DA9A:loc_FFF3DA9A
loc_FFF3DA98:
  ; XREF IN: 0xFFF3DA69(Code_Near_Jump), 0xFFF3DA6F(Code_Near_Jump), 0xFFF3DA75(Code_Near_Jump), 0xFFF3DA7C(Code_Near_Jump), 0xFFF3DA83(Code_Near_Jump), 0xFFF3DA8A(Code_Near_Jump)
  FFF3DA98  6611              mov.l   #1, r1
loc_FFF3DA9A:
  ; XREF IN: 0xFFF3DA97(Code_Near_Jump)
  FFF3DA9A  02                rts
