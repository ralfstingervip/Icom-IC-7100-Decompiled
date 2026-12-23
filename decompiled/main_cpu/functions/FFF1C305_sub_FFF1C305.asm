; ============================================================================
; Function: sub_FFF1C305
; Address:  0xFFF1C305 - 0xFFF1C350 (size=75 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B927 (sub_FFF1B771) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2103B (sub_FFF2103B) [Code_Near_Call]
;   -> 0xFFF055B9 (sub_FFF055B9) [Code_Near_Call]
;   -> 0xFFF05483 (sub_FFF05483) [Code_Near_Call]
; ============================================================================

sub_FFF1C305:
  ; XREF IN: 0xFFF1B927(Code_Near_Call)
  FFF1C305  7EA6              push.l  r6
  FFF1C307  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF1C30D  6606              mov.l   #0, r6
  FFF1C30F  F55002            btst    #0, 2[r5].b
  FFF1C312  2039              beq.b   loc_FFF1C34B  ; XREF OUT: 0xFFF1C34B:loc_FFF1C34B
  FFF1C314  FB4213D60000      mov.l   #byte_D613, r4  ; XREF OUT: 0x0000D613:byte_D613
  FFF1C31A  5845              movu.b  [r4], r5
  FFF1C31C  6115              cmp     #1, r5
  FFF1C31E  212D              bne.b   loc_FFF1C34B  ; XREF OUT: 0xFFF1C34B:loc_FFF1C34B
  FFF1C320  FB42B6B50000      mov.l   #byte_B5B6, r4  ; XREF OUT: 0x0000B5B6:byte_B5B6
  FFF1C326  F445              btst    #5, [r4].b
  FFF1C328  2023              beq.b   loc_FFF1C34B  ; XREF OUT: 0xFFF1C34B:loc_FFF1C34B
  FFF1C32A  6214              add     #1, r4
  FFF1C32C  F440              btst    #0, [r4].b
  FFF1C32E  201D              beq.b   loc_FFF1C34B  ; XREF OUT: 0xFFF1C34B:loc_FFF1C34B
  FFF1C330  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1C336  F454              btst    #4, [r5].b
  FFF1C338  19                bne.s   loc_FFF1C341  ; XREF OUT: 0xFFF1C341:loc_FFF1C341
  FFF1C339  05024D00          bsr.a   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF1C33D  6101              cmp     #0, r1
  FFF1C33F  200C              beq.b   loc_FFF1C34B  ; XREF OUT: 0xFFF1C34B:loc_FFF1C34B
loc_FFF1C341:
  ; XREF IN: 0xFFF1C338(Code_Near_Jump)
  FFF1C341  057892FE          bsr.a   sub_FFF055B9  ; XREF OUT: 0xFFF055B9:sub_FFF055B9
  FFF1C345  053E91FE          bsr.a   sub_FFF05483  ; XREF OUT: 0xFFF05483:sub_FFF05483
  FFF1C349  6616              mov.l   #1, r6
loc_FFF1C34B:
  ; XREF IN: 0xFFF1C312(Code_Near_Jump), 0xFFF1C31E(Code_Near_Jump), 0xFFF1C328(Code_Near_Jump), 0xFFF1C32E(Code_Near_Jump), 0xFFF1C33F(Code_Near_Jump)
  FFF1C34B  EF61              mov.l   r6, r1
  FFF1C34D  3F6601            rtsd    #4, r6-r6
