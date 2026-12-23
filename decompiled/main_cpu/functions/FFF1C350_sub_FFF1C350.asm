; ============================================================================
; Function: sub_FFF1C350
; Address:  0xFFF1C350 - 0xFFF1C383 (size=51 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B977 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF1C350:
  ; XREF IN: 0xFFF1B977(Code_Near_Call)
  FFF1C350  FB32B7D50000      mov.l   #byte_D5B7, r3  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1C356  5835              movu.b  [r3], r5
  FFF1C358  6105              cmp     #0, r5
  FFF1C35A  2128              bne.b   loc_FFF1C382  ; XREF OUT: 0xFFF1C382:loc_FFF1C382
  FFF1C35C  FB4213D60000      mov.l   #byte_D613, r4  ; XREF OUT: 0x0000D613:byte_D613
  FFF1C362  5845              movu.b  [r4], r5
  FFF1C364  6115              cmp     #1, r5
  FFF1C366  211C              bne.b   loc_FFF1C382  ; XREF OUT: 0xFFF1C382:loc_FFF1C382
  FFF1C368  FB52B7B50000      mov.l   #byte_B5B7, r5  ; XREF OUT: 0x0000B5B7:byte_B5B7
  FFF1C36E  F451              btst    #1, [r5].b
  FFF1C370  2012              beq.b   loc_FFF1C382  ; XREF OUT: 0xFFF1C382:loc_FFF1C382
  FFF1C372  F454              btst    #4, [r5].b
  FFF1C374  200E              beq.b   loc_FFF1C382  ; XREF OUT: 0xFFF1C382:loc_FFF1C382
  FFF1C376  FB5E01C008        mov.l   #byte_8C001, r5  ; XREF OUT: 0x0008C001:byte_8C001
  FFF1C37B  F55240            btst    #2, 40h[r5].b
  FFF1C37E  1C                bne.s   loc_FFF1C382  ; XREF OUT: 0xFFF1C382:loc_FFF1C382
  FFF1C37F  F83401            mov.b   #1, [r3]
loc_FFF1C382:
  ; XREF IN: 0xFFF1C35A(Code_Near_Jump), 0xFFF1C366(Code_Near_Jump), 0xFFF1C370(Code_Near_Jump), 0xFFF1C374(Code_Near_Jump), 0xFFF1C37E(Code_Near_Jump)
  FFF1C382  02                rts
