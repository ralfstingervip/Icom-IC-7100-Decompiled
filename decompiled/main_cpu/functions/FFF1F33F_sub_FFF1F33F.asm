; ============================================================================
; Function: sub_FFF1F33F
; Address:  0xFFF1F33F - 0xFFF1F374 (size=53 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF25C1D (sub_FFF25C17) [Code_Near_Call]
;   <- 0xFFF37A28 (sub_FFF37A08) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
; ============================================================================

sub_FFF1F33F:
  ; XREF IN: 0xFFF25C1D(Code_Near_Call), 0xFFF37A28(Code_Near_Call)
  FFF1F33F  7EA6              push.l  r6
  FFF1F341  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1F347  6606              mov.l   #0, r6
  FFF1F349  F55707            btst    #7, 7[r5].b
  FFF1F34C  2123              bne.b   loc_FFF1F36F  ; XREF OUT: 0xFFF1F36F:loc_FFF1F36F
  FFF1F34E  B251              movu.b  8[r5], r1
  FFF1F350  64F1              and     #0Fh, r1
  FFF1F352  0527F1FE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF1F356  FB325DB5F9FF      mov.l   #unk_FFF9B55D, r3  ; XREF OUT: 0xFFF9B55D:unk_FFF9B55D
  FFF1F35C  FEC134            movu.b  [r1, r3], r4
  FFF1F35F  6104              cmp     #0, r4
  FFF1F361  200E              beq.b   loc_FFF1F36F  ; XREF OUT: 0xFFF1F36F:loc_FFF1F36F
  FFF1F363  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1F369  F55709            btst    #7, 9[r5].b
  FFF1F36C  1B                bne.s   loc_FFF1F36F  ; XREF OUT: 0xFFF1F36F:loc_FFF1F36F
  FFF1F36D  6616              mov.l   #1, r6
loc_FFF1F36F:
  ; XREF IN: 0xFFF1F34C(Code_Near_Jump), 0xFFF1F361(Code_Near_Jump), 0xFFF1F36C(Code_Near_Jump)
  FFF1F36F  EF61              mov.l   r6, r1
  FFF1F371  3F6601            rtsd    #4, r6-r6
