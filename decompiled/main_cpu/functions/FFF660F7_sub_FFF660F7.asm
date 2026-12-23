; ============================================================================
; Function: sub_FFF660F7
; Address:  0xFFF660F7 - 0xFFF66158 (size=97 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6BD2D (sub_FFF6BCEC) [Code_Near_Call]
;   <- 0xFFF6BD6B (sub_FFF6BD59) [Code_Near_Call]
;   <- 0xFFF6BD91 (sub_FFF6BD78) [Code_Near_Call]
; ============================================================================

sub_FFF660F7:
  ; XREF IN: 0xFFF6BD2D(Code_Near_Call), 0xFFF6BD6B(Code_Near_Call), 0xFFF6BD91(Code_Near_Call)
  FFF660F7  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF660FD  F456              btst    #6, [r5].b
  FFF660FF  2158              bne.b   loc_FFF66157  ; XREF OUT: 0xFFF66157:loc_FFF66157
  FFF66101  FB32B81A0000      mov.l   #byte_1AB8, r3  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF66107  B03C              movu.b  1[r3], r4
  FFF66109  6134              cmp     #3, r4
  FFF6610B  204C              beq.b   loc_FFF66157  ; XREF OUT: 0xFFF66157:loc_FFF66157
  FFF6610D  6144              cmp     #4, r4
  FFF6610F  2048              beq.b   loc_FFF66157  ; XREF OUT: 0xFFF66157:loc_FFF66157
  FFF66111  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF66117  7C01              btst    #0, r1
  FFF66119  FCE95218          bmgeu   #2, 18h[r5].b
  FFF6611D  6114              cmp     #1, r4
  FFF6611F  1D                bne.s   loc_FFF66124  ; XREF OUT: 0xFFF66124:loc_FFF66124
  FFF66120  F15318            bset    #3, 18h[r5].b
  FFF66123  0C                bra.s   loc_FFF66127  ; XREF OUT: 0xFFF66127:loc_FFF66127
loc_FFF66124:
  ; XREF IN: 0xFFF6611F(Code_Near_Jump)
  FFF66124  F15B18            bclr    #3, 18h[r5].b
loc_FFF66127:
  ; XREF IN: 0xFFF66123(Code_Near_Jump)
  FFF66127  740201000080      cmp     #-7FFFFFFFh, r2
  FFF6612D  201B              beq.b   loc_FFF66148  ; XREF OUT: 0xFFF66148:loc_FFF66148
  FFF6612F  7402FFFFFF7F      cmp     #7FFFFFFFh, r2
  FFF66135  2013              beq.b   loc_FFF66148  ; XREF OUT: 0xFFF66148:loc_FFF66148
  FFF66137  7125F7            add     #-9, r2, r5
  FFF6613A  6102              cmp     #0, r2
  FFF6613C  2905              blt.b   loc_FFF66141  ; XREF OUT: 0xFFF66141:loc_FFF66141
  FFF6613E  712509            add     #9, r2, r5
loc_FFF66141:
  ; XREF IN: 0xFFF6613C(Code_Near_Jump)
  FFF66141  FD74850A          div     #0Ah, r5
  FFF66145  A1BD              mov.l   r5, 1Ch[r3]
  FFF66147  0B                bra.s   loc_FFF6614A  ; XREF OUT: 0xFFF6614A:loc_FFF6614A
loc_FFF66148:
  ; XREF IN: 0xFFF6612D(Code_Near_Jump), 0xFFF66135(Code_Near_Jump)
  FFF66148  A1BA              mov.l   r2, 1Ch[r3]
loc_FFF6614A:
  ; XREF IN: 0xFFF66147(Code_Near_Jump)
  FFF6614A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF66150  F056              bset    #6, [r5].b
  FFF66152  F054              bset    #4, [r5].b
  FFF66154  3C3104            mov.b   #4, 1[r3]
loc_FFF66157:
  ; XREF IN: 0xFFF660FF(Code_Near_Jump), 0xFFF6610B(Code_Near_Jump), 0xFFF6610F(Code_Near_Jump)
  FFF66157  02                rts
