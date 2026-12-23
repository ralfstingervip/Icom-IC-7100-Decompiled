; ============================================================================
; Function: sub_FFF0FA48
; Address:  0xFFF0FA48 - 0xFFF0FA8C (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F86A (sub_FFF0F85A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2103B (sub_FFF2103B) [Code_Near_Call]
; ============================================================================

sub_FFF0FA48:
  ; XREF IN: 0xFFF0F86A(Code_Near_Call)
  FFF0FA48  7EA6              push.l  r6
  FFF0FA4A  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0FA50  6616              mov.l   #1, r6
  FFF0FA52  F454              btst    #4, [r5].b
  FFF0FA54  1A                bne.s   loc_FFF0FA5E  ; XREF OUT: 0xFFF0FA5E:loc_FFF0FA5E
  FFF0FA55  05E61501          bsr.a   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF0FA59  6101              cmp     #0, r1
  FFF0FA5B  1B                bne.s   loc_FFF0FA5E  ; XREF OUT: 0xFFF0FA5E:loc_FFF0FA5E
  FFF0FA5C  6606              mov.l   #0, r6
loc_FFF0FA5E:
  ; XREF IN: 0xFFF0FA54(Code_Near_Jump), 0xFFF0FA5B(Code_Near_Jump)
  FFF0FA5E  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0FA64  B44D              movu.b  11h[r4], r5
  FFF0FA66  EF61              mov.l   r6, r1
  FFF0FA68  6105              cmp     #0, r5
  FFF0FA6A  201D              beq.b   loc_FFF0FA87  ; XREF OUT: 0xFFF0FA87:loc_FFF0FA87
  FFF0FA6C  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0FA72  F456              btst    #6, [r5].b
  FFF0FA74  2013              beq.b   loc_FFF0FA87  ; XREF OUT: 0xFFF0FA87:loc_FFF0FA87
  FFF0FA76  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF0FA7C  F456              btst    #6, [r5].b
  FFF0FA7E  14                beq.s   loc_FFF0FA82  ; XREF OUT: 0xFFF0FA82:loc_FFF0FA82
  FFF0FA7F  6601              mov.l   #0, r1
  FFF0FA81  0E                bra.s   loc_FFF0FA87  ; XREF OUT: 0xFFF0FA87:loc_FFF0FA87
loc_FFF0FA82:
  ; XREF IN: 0xFFF0FA7E(Code_Near_Jump)
  FFF0FA82  F457              btst    #7, [r5].b
  FFF0FA84  13                beq.s   loc_FFF0FA87  ; XREF OUT: 0xFFF0FA87:loc_FFF0FA87
  FFF0FA85  6611              mov.l   #1, r1
loc_FFF0FA87:
  ; XREF IN: 0xFFF0FA6A(Code_Near_Jump), 0xFFF0FA74(Code_Near_Jump), 0xFFF0FA81(Code_Near_Jump), 0xFFF0FA84(Code_Near_Jump)
  FFF0FA87  5B11              movu.b  r1, r1
  FFF0FA89  3F6601            rtsd    #4, r6-r6
