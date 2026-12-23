; ============================================================================
; Function: sub_FFF6F4C3
; Address:  0xFFF6F4C3 - 0xFFF6F51B (size=88 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6F46E (sub_FFF6F46E) [Code_Near_Jump]
;   <- 0xFFF6F47F (sub_FFF6F470) [Code_Near_Call]
; ============================================================================

sub_FFF6F4C3:
  ; XREF IN: 0xFFF6F46E(Code_Near_Jump), 0xFFF6F47F(Code_Near_Call)
  FFF6F4C3  7EA6              push.l  r6
  FFF6F4C5  FBF293270100      mov.l   #byte_12793, r15  ; XREF OUT: 0x00012793:byte_12793
  FFF6F4CB  58F5              movu.b  [r15], r5
  FFF6F4CD  EF56              mov.l   r5, r6
  FFF6F4CF  61A5              cmp     #0Ah, r5
  FFF6F4D1  2304              bltu.b  loc_FFF6F4D5  ; XREF OUT: 0xFFF6F4D5:loc_FFF6F4D5
  FFF6F4D3  6606              mov.l   #0, r6
loc_FFF6F4D5:
  ; XREF IN: 0xFFF6F4D1(Code_Near_Jump)
  FFF6F4D5  5B66              movu.b  r6, r6
  FFF6F4D7  FB12E8270000      mov.l   #byte_27E8, r1  ; XREF OUT: 0x000027E8:byte_27E8
  FFF6F4DD  FDC665            shll    #6, r6, r5
  FFF6F4E0  4B51              add     r5, r1
  FFF6F4E2  FB22A0270000      mov.l   #byte_27A0, r2  ; XREF OUT: 0x000027A0:byte_27A0
  FFF6F4E8  754340            mov.l   #40h, r3 ; '@'
  FFF6F4EB  7F8F              smovf
  FFF6F4ED  6216              add     #1, r6
  FFF6F4EF  5B66              movu.b  r6, r6
  FFF6F4F1  61A6              cmp     #0Ah, r6
  FFF6F4F3  2304              bltu.b  loc_FFF6F4F7  ; XREF OUT: 0xFFF6F4F7:loc_FFF6F4F7
  FFF6F4F5  6606              mov.l   #0, r6
loc_FFF6F4F7:
  ; XREF IN: 0xFFF6F4F3(Code_Near_Jump)
  FFF6F4F7  FB2294270100      mov.l   #byte_12794, r2  ; XREF OUT: 0x00012794:byte_12794
  FFF6F4FD  5824              movu.b  [r2], r4
  FFF6F4FF  4746              cmp     r4, r6
  FFF6F501  210F              bne.b   loc_FFF6F510  ; XREF OUT: 0xFFF6F510:loc_FFF6F510
  FFF6F503  6214              add     #1, r4
  FFF6F505  C324              mov.b   r4, [r2]
  FFF6F507  5B44              movu.b  r4, r4
  FFF6F509  61A4              cmp     #0Ah, r4
  FFF6F50B  2305              bltu.b  loc_FFF6F510  ; XREF OUT: 0xFFF6F510:loc_FFF6F510
  FFF6F50D  F82400            mov.b   #0, [r2]
loc_FFF6F510:
  ; XREF IN: 0xFFF6F501(Code_Near_Jump), 0xFFF6F50B(Code_Near_Jump)
  FFF6F510  FBF293270100      mov.l   #byte_12793, r15  ; XREF OUT: 0x00012793:byte_12793
  FFF6F516  C3F6              mov.b   r6, [r15]
  FFF6F518  3F6601            rtsd    #4, r6-r6
