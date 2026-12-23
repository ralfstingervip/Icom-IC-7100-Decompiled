; ============================================================================
; Function: sub_FFF12066
; Address:  0xFFF12066 - 0xFFF1208F (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11F4D (sub_FFF11F21) [Code_Near_Call]
; ============================================================================

sub_FFF12066:
  ; XREF IN: 0xFFF11F4D(Code_Near_Call)
  FFF12066  FB42362C0000      mov.l   #byte_2C36, r4  ; XREF OUT: 0x00002C36:byte_2C36
  FFF1206C  B0C5              movu.b  2[r4], r5
  FFF1206E  3C4303            mov.b   #3, 3[r4]
  FFF12071  6155              cmp     #5, r5
  FFF12073  200C              beq.b   loc_FFF1207F  ; XREF OUT: 0xFFF1207F:loc_FFF1207F
  FFF12075  6115              cmp     #1, r5
  FFF12077  10                beq.s   loc_FFF1207F  ; XREF OUT: 0xFFF1207F:loc_FFF1207F
  FFF12078  6135              cmp     #3, r5
  FFF1207A  15                beq.s   loc_FFF1207F  ; XREF OUT: 0xFFF1207F:loc_FFF1207F
  FFF1207B  3D42C8            mov.w   #-38h, 4[r4]
  FFF1207E  0C                bra.s   loc_FFF12082  ; XREF OUT: 0xFFF12082:loc_FFF12082
loc_FFF1207F:
  ; XREF IN: 0xFFF12073(Code_Near_Jump), 0xFFF12077(Code_Near_Jump), 0xFFF1207A(Code_Near_Jump)
  FFF1207F  3D4264            mov.w   #64h, 4[r4] ; 'd'
loc_FFF12082:
  ; XREF IN: 0xFFF1207E(Code_Near_Jump)
  FFF12082  FB5204370000      mov.l   #byte_3704, r5  ; XREF OUT: 0x00003704:byte_3704
  FFF12088  3D5100            mov.w   #0, 2[r5]
  FFF1208B  3C4203            mov.b   #3, 2[r4]
  FFF1208E  02                rts
