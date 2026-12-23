; ============================================================================
; Function: sub_FFF6E3C4
; Address:  0xFFF6E3C4 - 0xFFF6E406 (size=66 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6DFD2 (sub_FFF6E395) [Code_Near_Call]
;   <- 0xFFF6E009 (sub_FFF6E395) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5FAC8 (sub_FFF5FAC8) [Code_Near_Call]
; ============================================================================

sub_FFF6E3C4:
  ; XREF IN: 0xFFF6DFD2(Code_Near_Call), 0xFFF6E009(Code_Near_Call)
  FFF6E3C4  7EA6              push.l  r6
  FFF6E3C6  FB327E260100      mov.l   #byte_1267E, r3  ; XREF OUT: 0x0001267E:byte_1267E
  FFF6E3CC  5835              movu.b  [r3], r5
  FFF6E3CE  FB427F260100      mov.l   #byte_1267F, r4  ; XREF OUT: 0x0001267F:byte_1267F
  FFF6E3D4  6215              add     #1, r5
  FFF6E3D6  EF16              mov.l   r1, r6
  FFF6E3D8  C335              mov.b   r5, [r3]
  FFF6E3DA  F84401            mov.b   #1, [r4]
  FFF6E3DD  6101              cmp     #0, r1
  FFF6E3DF  2A06              bgt.b   loc_FFF6E3E5  ; XREF OUT: 0xFFF6E3E5:loc_FFF6E3E5
  FFF6E3E1  6625              mov.l   #2, r5
  FFF6E3E3  2E12              bra.b   loc_FFF6E3F5  ; XREF OUT: 0xFFF6E3F5:loc_FFF6E3F5
loc_FFF6E3E5:
  ; XREF IN: 0xFFF6E3DF(Code_Near_Jump), 0xFFF6E3F3(Code_Near_Jump)
  FFF6E3E5  6612              mov.l   #1, r2
  FFF6E3E7  EF61              mov.l   r6, r1
  FFF6E3E9  05DF16FF          bsr.a   sub_FFF5FAC8  ; XREF OUT: 0xFFF5FAC8:sub_FFF5FAC8
  FFF6E3ED  711500            add     #0, r1, r5
  FFF6E3F0  15                beq.s   loc_FFF6E3F5  ; XREF OUT: 0xFFF6E3F5:loc_FFF6E3F5
  FFF6E3F1  6105              cmp     #0, r5
  FFF6E3F3  28F2              bge.b   loc_FFF6E3E5  ; XREF OUT: 0xFFF6E3E5:loc_FFF6E3E5
loc_FFF6E3F5:
  ; XREF IN: 0xFFF6E3E3(Code_Near_Jump), 0xFFF6E3F0(Code_Near_Jump)
  FFF6E3F5  FB327E260100      mov.l   #byte_1267E, r3  ; XREF OUT: 0x0001267E:byte_1267E
  FFF6E3FB  5834              movu.b  [r3], r4
  FFF6E3FD  EF51              mov.l   r5, r1
  FFF6E3FF  6014              sub     #1, r4
  FFF6E401  C334              mov.b   r4, [r3]
  FFF6E403  3F6601            rtsd    #4, r6-r6
