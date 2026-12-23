; ============================================================================
; Function: sub_FFF395B7
; Address:  0xFFF395B7 - 0xFFF395DA (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF496C1 (sub_FFF4957B) [Code_Near_Call]
; ============================================================================

sub_FFF395B7:
  ; XREF IN: 0xFFF496C1(Code_Near_Call)
  FFF395B7  FB4210D90000      mov.l   #byte_D910, r4  ; XREF OUT: 0x0000D910:byte_D910
  FFF395BD  5845              movu.b  [r4], r5
  FFF395BF  FB4211D90000      mov.l   #byte_D911, r4  ; XREF OUT: 0x0000D911:byte_D911
  FFF395C5  6105              cmp     #0, r5
  FFF395C7  FCDB11            scne.l  r1
  FFF395CA  5845              movu.b  [r4], r5
  FFF395CC  7555AA            cmp     #-56h, r5
  FFF395CF  1C                bne.s   loc_FFF395D3  ; XREF OUT: 0xFFF395D3:loc_FFF395D3
  FFF395D0  6631              mov.l   #3, r1
  FFF395D2  02                rts
loc_FFF395D3:
  ; XREF IN: 0xFFF395CF(Code_Near_Jump)
  FFF395D3  7555CC            cmp     #-34h, r5
  FFF395D6  1B                bne.s   loc_FFF395D9  ; XREF OUT: 0xFFF395D9:loc_FFF395D9
  FFF395D7  6621              mov.l   #2, r1
loc_FFF395D9:
  ; XREF IN: 0xFFF395D6(Code_Near_Jump)
  FFF395D9  02                rts
