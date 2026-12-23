; ============================================================================
; Function: sub_FFF1C550
; Address:  0xFFF1C550 - 0xFFF1C589 (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B951 (sub_FFF1B771) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3F787 (sub_FFF3F787) [Code_Near_Call]
;   -> 0xFFF1C530 (sub_FFF1C530) [Code_Near_Jump]
; ============================================================================

sub_FFF1C550:
  ; XREF IN: 0xFFF1B951(Code_Near_Call)
  FFF1C550  6601              mov.l   #0, r1
  FFF1C552  05353202          bsr.a   sub_FFF3F787  ; XREF OUT: 0xFFF3F787:sub_FFF3F787
  FFF1C556  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF1C55C  F55402            btst    #4, 2[r5].b
  FFF1C55F  2025              beq.b   loc_FFF1C584  ; XREF OUT: 0xFFF1C584:loc_FFF1C584
  FFF1C561  FB4213D60000      mov.l   #byte_D613, r4  ; XREF OUT: 0x0000D613:byte_D613
  FFF1C567  5845              movu.b  [r4], r5
  FFF1C569  6115              cmp     #1, r5
  FFF1C56B  211D              bne.b   loc_FFF1C588  ; XREF OUT: 0xFFF1C588:loc_FFF1C588
  FFF1C56D  FB52B7B50000      mov.l   #byte_B5B7, r5  ; XREF OUT: 0x0000B5B7:byte_B5B7
  FFF1C573  F455              btst    #5, [r5].b
  FFF1C575  2013              beq.b   loc_FFF1C588  ; XREF OUT: 0xFFF1C588:loc_FFF1C588
  FFF1C577  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1C57D  F55301            btst    #3, 1[r5].b
  FFF1C580  1C                bne.s   loc_FFF1C584  ; XREF OUT: 0xFFF1C584:loc_FFF1C584
  FFF1C581  6611              mov.l   #1, r1
  FFF1C583  0B                bra.s   loc_FFF1C586  ; XREF OUT: 0xFFF1C586:loc_FFF1C586
loc_FFF1C584:
  ; XREF IN: 0xFFF1C55F(Code_Near_Jump), 0xFFF1C580(Code_Near_Jump)
  FFF1C584  6601              mov.l   #0, r1
loc_FFF1C586:
  ; XREF IN: 0xFFF1C583(Code_Near_Jump)
  FFF1C586  2EAA              bra.b   sub_FFF1C530  ; XREF OUT: 0xFFF1C530:sub_FFF1C530
loc_FFF1C588:
  ; XREF IN: 0xFFF1C56B(Code_Near_Jump), 0xFFF1C575(Code_Near_Jump)
  FFF1C588  02                rts
